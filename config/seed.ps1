# Per-user offline cache seed (idempotent, safe to re-run):
#   tree-sitter highlighting -> %XDG_DATA_HOME% or ~\.local\share\opentui\tree-sitter\
#   all vendored plugins     -> %XDG_CACHE_HOME% or ~\.cache\opencode\npm\<key>\<ms>\node_modules
# rg needs no seeding: it ships in bin\ (added to PATH via env.ps1)
$ErrorActionPreference = "Stop"
$Assets = Join-Path $PSScriptRoot "assets"

$DataHome = $env:XDG_DATA_HOME
if (-not $DataHome) { $DataHome = Join-Path $HOME ".local\share" }
$CacheHome = $env:XDG_CACHE_HOME
if (-not $CacheHome) { $CacheHome = Join-Path $HOME ".cache" }

$TsDir = Join-Path $DataHome "opentui\tree-sitter"
New-Item -ItemType Directory -Force -Path (Join-Path $TsDir "languages") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $TsDir "queries") | Out-Null
Copy-Item -Force -ErrorAction SilentlyContinue (Join-Path $Assets "tree-sitter\languages\*.wasm") (Join-Path $TsDir "languages")
Copy-Item -Force -ErrorAction SilentlyContinue (Join-Path $Assets "tree-sitter\queries\*.scm") (Join-Path $TsDir "queries")
Write-Host "[seed] tree-sitter -> $TsDir"

Get-ChildItem -Directory (Join-Path $Assets "npm") | ForEach-Object {
  $nodeModules = Join-Path $_.FullName "node_modules"
  if (Test-Path $nodeModules) {
    $gen = Join-Path (Join-Path $CacheHome "opencode\npm\$($_.Name)") ([DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds())
    New-Item -ItemType Directory -Force -Path $gen | Out-Null
    Copy-Item -Recurse -Force $nodeModules (Join-Path $gen "node_modules")
    Write-Host "[seed] $($_.Name) -> $gen"
  }
}
