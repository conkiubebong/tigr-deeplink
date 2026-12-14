# Cross-build the Linux tests on Windows and run them under WSL.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests_linux.ps1 [-Compiler daomai.exe] [-Distro Debian] [-Out dir]
param(
    [string]$Compiler = 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe',
    [string]$Distro   = 'Debian',
    [string]$Out      = ''
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if ($Out -eq '') { $Out = Join-Path $root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path $Out).Path
Set-Location $root
$bin = Join-Path $Out 'test_deeplink_linux'
& $Compiler build 'tests\test_deeplink_linux.tg' --path $root --target=linux -o $bin
if ($LASTEXITCODE -ne 0) { Write-Host 'build failed'; exit 1 }
$binWsl = (wsl -d $Distro -- wslpath -a ($bin -replace '\\', '/'))
$shWsl = (wsl -d $Distro -- wslpath -a ((Join-Path $PSScriptRoot 'run_tests_linux.sh') -replace '\\', '/'))
wsl -d $Distro -- sh $shWsl $binWsl
exit $LASTEXITCODE
