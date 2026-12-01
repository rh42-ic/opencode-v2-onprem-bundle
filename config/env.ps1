# opencode v2 onprem bundle - static env file (all users source the same file; no per-user generation)
# Self-locating: prepends this directory's bin\ to PATH. Usage (dot-source, in PowerShell):
#   . .\env.ps1
$env:PATH = (Join-Path $PSScriptRoot "bin") + [IO.Path]::PathSeparator + $env:PATH
# Disable online behavior (airgapped machines; opencode v2 has no config equivalent for these three)
$env:OPENCODE_DISABLE_AUTOUPDATE = "1"
$env:OPENCODE_DISABLE_MODELS_FETCH = "1"
$env:OPENCODE_DISABLE_FREE_MODELS = "1"
# Tier-2 (intranet npm registry mirror) and other network settings are left to the user; nothing is preset here.
