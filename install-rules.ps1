# Copies the handbook's path-scoped rules into the user-level Claude Code rules folder.
# Re-run after editing anything in .\rules\ . The handbook copy is the source of truth.
$src = Join-Path $PSScriptRoot 'rules'
$dst = Join-Path $env:USERPROFILE '.claude\rules'
New-Item -ItemType Directory -Force $dst | Out-Null
Copy-Item (Join-Path $src '*.md') $dst -Force
Get-ChildItem $dst -Filter *.md | ForEach-Object { "{0}  {1} bytes" -f $_.Name, $_.Length }
