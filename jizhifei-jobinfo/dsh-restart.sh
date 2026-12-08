#!/usr/bin/env bash
# Restart (or start) the dsh web backend on 127.0.0.1:3080 from OUTSIDE it.
#
# Why a script instead of a plain kill: dsh web has PPID=1 and no systemd unit,
# so nothing brings it back. This script runs in its own session (setsid), so it
# survives the very process it kills, then re-executes the captured command line
# with the captured environment and cwd.
#
# The front door (dsh-auth Caddy on :18986) is a systemd service and is NOT
# touched, so the page shows 502 for a few seconds and works again on refresh.
#
# Usage:
#   ./dsh-restart.sh              restart the backend (start it if it is down)
#   ./dsh-restart.sh --dry-run    print the plan, change nothing
#   ./dsh-restart.sh --start-only only start when nothing is listening
#   RESTART_DELAY=20 ./dsh-restart.sh    wait longer before killing (default 10)
#
# Run it detached so it outlives this shell:
#   setsid nohup ./dsh-restart.sh >>logs/restart.log 2>&1 &
set -uo pipefail

PORT="${DSH_WEB_PORT:-3080}"
HOSTPORT="127.0.0.1:${PORT}"
DELAY="${RESTART_DELAY:-10}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASE="${DSH_HELPER_DIR:-$HERE}"
LOG="${BASE}/logs/restart-$(date +%Y%m%d-%H%M%S).log"
START_LOG="${BASE}/logs/backend.log"
LOCK="${BASE}/logs/.restart.lock"

MODE="restart"
case "${1:-}" in
  --dry-run)    MODE="dry-run" ;;
  --start-only) MODE="start-only" ;;
  "")           ;;
  *) echo "unknown argument: $1 (use --dry-run or --start-only)" >&2; exit 2 ;;
esac

mkdir -p "${BASE}/logs"
exec 9>"${LOCK}"
flock -n 9 || { echo "another restart is already running" >&2; exit 1; }

log() { printf '[%s] %s\n' "$(date -Is)" "$*" | tee -a "$LOG"; }

# Any process listening on the port (ss first, argv scan as a fallback).
port_pid() {
  ss -ltnpH "sport = :${PORT}" 2>/dev/null \
    | grep -o 'pid=[0-9]*' | head -1 | cut -d= -f2
}
fallback_pid() {
  pgrep -f "dsh web .*--port ${PORT}( |$)" 2>/dev/null | head -1
}
listening() {
  ss -ltnH "sport = :${PORT}" 2>/dev/null | grep -q .
}
healthy() {
  local code
  code="$(curl -s -o /dev/null -m 3 -w '%{http_code}' "http://${HOSTPORT}/" 2>/dev/null)"
  case "$code" in 2*|3*) return 0 ;; esac
  listening
}

PID="$(port_pid || true)"
[ -n "${PID:-}" ] || PID="$(fallback_pid || true)"

log "mode=${MODE} port=${PORT} pid=${PID:-<none>} delay=${DELAY}s"

if [ "$MODE" = "start-only" ] && [ -n "${PID:-}" ] && healthy; then
  log "start-only: backend already up on pid=${PID}; nothing to do"
  exit 0
fi

# If it is down and we were only asked to restart, there is nothing to capture:
# fall back to a last-known command line recorded by a previous run.
SNAPSHOT="${BASE}/logs/backend.argv"
if [ -z "${PID:-}" ]; then
  if [ "$MODE" = "start-only" ] || [ "$MODE" = "restart" ]; then
    if [ -s "${SNAPSHOT}" ]; then
      log "nothing is listening; replaying last known command line from ${SNAPSHOT}"
      mapfile -d '' ARGV < "${SNAPSHOT}"
      CWD="$(cat "${BASE}/logs/backend.cwd" 2>/dev/null || echo "$HOME")"
    else
      log "nothing is listening and no snapshot exists; nothing to start from"
      exit 1
    fi
  fi
else
  CWD="$(readlink -f "/proc/${PID}/cwd" 2>/dev/null || echo "$HOME")"
  mapfile -d '' ARGV < "/proc/${PID}/cmdline"
  # Record what to replay if a later run finds the backend already dead.
  cp "/proc/${PID}/cmdline" "${SNAPSHOT}" 2>/dev/null || true
  printf '%s' "$CWD" > "${BASE}/logs/backend.cwd"
fi

# Re-read the backend's own environment: a shell started by the harness has a
# scrubbed environment and would start a backend without its DSH_AUTH_* / DSH_*
# variables. Capturing from /proc keeps the restart faithful.
if [ -n "${PID:-}" ] && [ -r "/proc/${PID}/environ" ]; then
  ENVFILE="${BASE}/logs/backend.env"
  cp "/proc/${PID}/environ" "${ENVFILE}" 2>/dev/null || true
fi
if [ -s "${BASE}/logs/backend.env" ]; then
  while IFS= read -r -d '' kv; do export "${kv?}" 2>/dev/null || true; done < "${BASE}/logs/backend.env"
  log "environment: replayed $(tr -cd '\0' < "${BASE}/logs/backend.env" | wc -c) variables from the running backend"
else
  log "WARNING: no captured environment; starting with the current shell environment"
fi

[ "${#ARGV[@]}" -gt 0 ] || { log "captured an empty command line; refusing to act"; exit 1; }
CMDSTRING="$(printf '%q ' "${ARGV[@]}")"
log "cwd=${CWD}"
log "argv=${CMDSTRING}"

if [ "$MODE" = "dry-run" ]; then
  log "dry run: env captured, would wait ${DELAY}s, then exec the argv above"
  log "port listening: $(listening && echo yes || echo no); healthy: $(healthy && echo yes || echo no)"
  exit 0
fi

log "waiting ${DELAY}s before touching the backend"
sleep "${DELAY}"

if [ -n "${PID:-}" ] && kill -0 "$PID" 2>/dev/null; then
  log "sending SIGTERM to ${PID}"
  kill -TERM "$PID" 2>/dev/null || true
  for _ in $(seq 1 15); do kill -0 "$PID" 2>/dev/null || break; sleep 1; done
  if kill -0 "$PID" 2>/dev/null; then
    log "still alive after 15s; sending SIGKILL"
    kill -KILL "$PID" 2>/dev/null || true
    sleep 2
  fi
  log "stopped: $(kill -0 "$PID" 2>/dev/null && echo no || echo yes)"
else
  log "backend was not running"
fi

for _ in $(seq 1 10); do listening || break; sleep 1; done
if listening; then
  log "ERROR: port ${PORT} still busy after stopping; refusing to start a second instance"
  exit 1
fi

# Start detached: new session, so it outlives this script and any terminal.
attempt=0
while [ "$attempt" -lt 3 ]; do
  attempt=$((attempt + 1))
  log "start attempt ${attempt}: cd ${CWD} && ${CMDSTRING}"
  (
    cd "$CWD" || exit 1
    # 9>&- 必须保留：否则新后端会继承本脚本持有的锁 fd，
    # 从此一直占着 .restart.lock，下一次重启永远报 "another restart is already running"。
    # 2026-12-09 踩过：101400 持锁 70 分钟，导致企微修不了。
    setsid nohup "${ARGV[@]}" >>"${START_LOG}" 2>&1 </dev/null 9>&- &
  )
  for _ in $(seq 1 30); do healthy && break; sleep 1; done
  if healthy; then
    NEWPID="$(port_pid || true)"
    log "OK: backend is up, pid=${NEWPID:-?}, port=${PORT}, health=ok"
    log "front door on :18986 was never touched; refresh the page to reconnect"
    exit 0
  fi
  log "attempt ${attempt} did not come up healthy; port listening: $(listening && echo yes || echo no)"
  sleep 2
done

log "FAILED after 3 attempts; see ${START_LOG} and ${LOG}"
log "manual recovery: cd ${CWD} && ${CMDSTRING}"
exit 1
