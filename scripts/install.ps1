# opencode v2 onprem bundle installer - pure copy ONLY: bin/ assets/ schema/ config/ env.ps1 seed.ps1 -> PREFIX
#
# Usage (elevated PowerShell only if installing to a system location):
#   .\install.ps1                       # default: ~\opencode
#   .\install.ps1 -Prefix "C:\opencode"
# User side (in the install dir, after '. .\env.ps1'): .\seed.ps1   # per-user cache seed (idempotent)
# Config: copy config\opencode.airgap.jsonc to ~\.config\opencode\opencode.jsonc and fill in your provider.
param(
  [string]$Prefix = (Join-Path $HOME "opencode")
)

$ScriptDir = $PSScriptRoot

Write-Host "[install] installing to $Prefix"
foreach ($d in @("bin", "config", "schema", "assets")) {
  New-Item -ItemType Directory -Force -Path (Join-Path $Prefix $d) | Out-Null
}
Copy-Item -Force (Join-Path $ScriptDir "bin\opencode.exe") (Join-Path $Prefix "bin\")
Copy-Item -Force (Join-Path $ScriptDir "bin\rg.exe") (Join-Path $Prefix "bin\")
Copy-Item -Recurse -Force (Join-Path $ScriptDir "assets\*") (Join-Path $Prefix "assets\")
Copy-Item -Recurse -Force (Join-Path $ScriptDir "config\*") (Join-Path $Prefix "config\")
Copy-Item -Recurse -Force (Join-Path $ScriptDir "schema\*") (Join-Path $Prefix "schema\")
Copy-Item -Force -Path (Join-Path $ScriptDir "README.md"), `
  (Join-Path $ScriptDir "MANIFEST.json"), `
  (Join-Path $ScriptDir "install.ps1"), `
  (Join-Path $ScriptDir "seed.ps1"), `
  (Join-Path $ScriptDir "env.ps1") -Destination $Prefix
Write-Host "[install] done. Users: cd $Prefix; . .\env.ps1; .\seed.ps1"
