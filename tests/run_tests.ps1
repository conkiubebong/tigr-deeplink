# Build and run the tigr_deeplink tests (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Compiler daomai.exe] [-Win32 path] [-Out dir]
param(
    [string]$Compiler = 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe',
    [string]$Win32    = 'e:\github\tigr_win32',
    [string]$Out      = ''
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if ($Out -eq '') { $Out = Join-Path $root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null
Set-Location $root
$exe = Join-Path $Out 'test_deeplink.exe'
& $Compiler build 'tests\test_deeplink.tg' --release --path $root --path $Win32 -o $exe
if ($LASTEXITCODE -ne 0) { Write-Host 'build failed'; exit 1 }
& $exe
exit $LASTEXITCODE
