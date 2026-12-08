# Cleaner: scan my brain files and report garbage. Read-only.
$roots = @(
  'D:\DSH Space\AgentBundles\lead-preset\brain',
  'D:\DSH Space\AgentBundles\copy-preset\brain'
)
$now = Get-Date
$files = @()
foreach ($r in $roots) { if (Test-Path $r) { $files += Get-ChildItem $r -Recurse -File -Filter *.md } }
if ($files.Count -eq 0) { Write-Output 'NO BRAIN FILES FOUND'; exit }

Write-Output '== FILES =='
foreach ($f in ($files | Sort-Object FullName)) {
  $lines = [System.IO.File]::ReadAllLines($f.FullName,[System.Text.Encoding]::UTF8).Count
  $age = [int]($now - $f.LastWriteTime).TotalDays
  Write-Output ("{0,-28} {1,4} lines {2,7} B  {3,4} d" -f $f.Name, $lines, $f.Length, $age)
}

Write-Output ''
Write-Output '== GARBAGE =='
$found = $false

foreach ($f in $files) {
  $lines = [System.IO.File]::ReadAllLines($f.FullName,[System.Text.Encoding]::UTF8).Count
  if ($lines -gt 200) { Write-Output ("[LONG] {0}: {1} lines - split or trim" -f $f.Name, $lines); $found = $true }
}

$map = @{}
foreach ($f in $files) {
  foreach ($ln in [System.IO.File]::ReadAllLines($f.FullName,[System.Text.Encoding]::UTF8)) {
    $t = $ln.Trim()
    if ($t.Length -ge 24 -and $t -notmatch '^#|^\||^---|^```') {
      if (-not $map.ContainsKey($t)) { $map[$t] = New-Object System.Collections.ArrayList }
      [void]$map[$t].Add($f.Name)
    }
  }
}
$dups = $map.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 } | Select-Object -First 12
foreach ($d in $dups) {
  $preview = $d.Key
  if ($preview.Length -gt 36) { $preview = $preview.Substring(0, 36) }
  Write-Output ("[DUP x{0}] {1}" -f $d.Value.Count, $preview)
  $found = $true
}

foreach ($f in $files) {
  $m = Select-String -LiteralPath $f.FullName -Pattern 'TODO|TBD|FIXME' -ErrorAction SilentlyContinue
  foreach ($x in $m) { Write-Output ("[OPEN] {0}:{1} {2}" -f $f.Name, $x.LineNumber, $x.Line.Trim()); $found = $true }
}

foreach ($r in $roots) {
  if (Test-Path $r) {
    Get-ChildItem $r -Recurse -File -Include *.bak,*.old,*.tmp | ForEach-Object {
      Write-Output ("[JUNK] {0}" -f $_.FullName); $found = $true
    }
  }
}

foreach ($f in $files) {
  if (($now - $f.LastWriteTime).TotalDays -gt 60) {
    Write-Output ("[STALE] {0}: {1} d untouched" -f $f.Name, [int]($now - $f.LastWriteTime).TotalDays)
    $found = $true
  }
}

if (-not $found) { Write-Output 'clean - nothing obvious' }
Write-Output ''
Write-Output '== END: report only, deletion is my call =='
