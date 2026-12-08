#!/usr/bin/env bash
# check-all.sh —— 一次查完"活着没"，能自己修的自己修
#
# 查三件事：
#   1. dsh web 后端        —— 端口 + 健康检查
#   2. 企微通道            —— 最后一次活动时间 + 是否存在到腾讯的长连接
#   3. agent-bridge（腾讯云面板显示的那个"运行中/已停止"）
#                          —— 不是 ready 就自动重启它（这个不会打断会话）
#
# 用法：./check-all.sh           查，必要时修
#      ./check-all.sh --no-fix   只查不动
#
# 为什么 bridge 要单独管：它开机时扫一次 ~/.agent-bridge/agents.json，
# 之后不会自己重扫。dsh 后起来时它就一直停在 waiting: no_agents，
# 腾讯云面板于是显示"已停止"，刷新也没用。2026-12-09 踩过。
set -uo pipefail
export PATH="/home/ubuntu/.local/node/bin:/home/ubuntu/.local/share/pnpm:$PATH"
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"

PORT="${DSH_WEB_PORT:-3080}"
OFFICE_SESSIONS="${DSH_HOME:-$HOME/.dsh}/sessions/--home-ubuntu-office--"
FIX=1
[ "${1:-}" = "--no-fix" ] && FIX=0

ok()   { printf '  \033[32m✓\033[0m %s\n' "$*"; }
bad()  { printf '  \033[31m✗\033[0m %s\n' "$*"; }
WARN=0
warn() { WARN=$((WARN+1)); printf '  \033[33m!\033[0m %s\n' "$*"; }
say()  { printf '%s\n' "$*"; }

PROBLEMS=0
say "== $(date '+%F %T') =="

# ── 1. dsh web ─────────────────────────────────────────────
say "[1] dsh web"
PID="$(ss -ltnpH "sport = :${PORT}" 2>/dev/null | grep -o 'pid=[0-9]*' | head -1 | cut -d= -f2)"
if [ -n "${PID:-}" ]; then
  CODE="$(curl -s -o /dev/null -m 3 -w '%{http_code}' "http://127.0.0.1:${PORT}/" 2>/dev/null)"
  case "$CODE" in
    2*|3*|401) ok "pid=${PID} 在跑，http=${CODE}" ;;
    *) bad "pid=${PID} 在占端口但 http=${CODE:-无响应}"; PROBLEMS=$((PROBLEMS+1)) ;;
  esac
else
  bad "端口 ${PORT} 无人监听"
  PROBLEMS=$((PROBLEMS+1))
fi

# ── 2. 企微通道 ────────────────────────────────────────────
say "[2] 企微通道"
if [ -d "$OFFICE_SESSIONS" ]; then
  # 必须看会话文件本身的 mtime：目录 mtime 只在新增文件时变，
  # 复用一个已有会话时目录不动、文件在长（2026-12-09 因此误判过一次"消息没到"）。
  LAST_LINE="$(find "$OFFICE_SESSIONS" -path '*wecom-*' -name 'session.v4.jsonl.zstd' -printf '%T@ %h\n' 2>/dev/null | sort -rn | head -1)"
  if [ -n "$LAST_LINE" ]; then
    LAST_TS="${LAST_LINE%% *}"; LAST="$(basename "${LAST_LINE#* }")"
    AGE_MIN=$(( ( $(date +%s) - ${LAST_TS%.*} ) / 60 ))
    if [ "$AGE_MIN" -le 30 ]; then ok "最近一次活动 ${AGE_MIN} 分钟前（${LAST}）"
    elif [ "$AGE_MIN" -le 720 ]; then warn "最近一次活动 ${AGE_MIN} 分钟前 —— 超过半小时没动，可能已断"
    else warn "最后一次活动是很久以前（${AGE_MIN} 分钟）"
    fi
  else
    warn "找不到企微会话记录（还没人给它发过消息？）"
  fi
else
  warn "办公室会话目录不存在：$OFFICE_SESSIONS"
fi
CONNS="$(ss -tnp 2>/dev/null | grep -c ${PID:-none} 2>/dev/null || echo 0)"
if [ -n "${PID:-}" ] && [ "$CONNS" -gt 0 ]; then ok "进程有 ${CONNS} 条在途连接"
else warn "没看到在途连接"; fi
say "    判据：企微是否真通，看的是"消息有没有落到会话"，不是"看着连着"。"

# ── 3. agent-bridge ───────────────────────────────────────
say "[3] agent-bridge（腾讯云面板那个状态）"
if systemctl --user list-unit-files agent-bridge.service >/dev/null 2>&1; then
  ST="$(systemctl --user show agent-bridge -p StatusText --value 2>/dev/null)"
  ACT="$(systemctl --user show agent-bridge -p ActiveState --value 2>/dev/null)"
  case "$ST" in
    ready*) ok "active=${ACT}，status=${ST}" ;;
    *)
      bad "active=${ACT}，status=${ST:-空}"
      PROBLEMS=$((PROBLEMS+1))
      if [ "$FIX" = 1 ] && [ "$ACT" = "active" ]; then
        say "    自动修复：重启 agent-bridge"
        systemctl --user restart agent-bridge >/dev/null 2>&1
        sleep 6
        ST2="$(systemctl --user show agent-bridge -p StatusText --value 2>/dev/null)"
        case "$ST2" in ready*) ok "修复后：${ST2}" ;; *) bad "重启后仍是：${ST2:-空}" ;; esac
      fi
      ;;
  esac
else
  warn "这台机器没装 agent-bridge.service（不是腾讯云镜像？）"
fi

say "== 结论 =="
if [ "$PROBLEMS" -eq 0 ] && [ "$WARN" -eq 0 ]; then ok "三项都正常"
elif [ "$PROBLEMS" -eq 0 ]; then say "  ${WARN} 项警告，无硬故障"
else bad "${PROBLEMS} 项需要处理，${WARN} 项警告（见上）"; fi
