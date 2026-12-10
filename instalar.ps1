# Instala o binário oficial do OpenCode na pasta portátil.
# Uso: .\instalar.ps1 [-Baseline]
param(
    [switch]$Baseline  # para CPUs antigas sem AVX2
)
$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$bin  = Join-Path $root "bin"
$tmp  = Join-Path $root "tmp"
New-Item -ItemType Directory -Force -Path $bin, $tmp | Out-Null

$arch = if ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { "arm64" } else { "x64" }
if ($Baseline) { $arch = "$arch-baseline" }

$url = "https://opencode.ai/update/api/latest/cli/opencode/opencode-windows-$arch.zip"
$zip = Join-Path $tmp "opencode-windows-$arch.zip"
$ext = Join-Path $tmp "extract"

Write-Host "Baixando $url"
Invoke-WebRequest -Uri $url -OutFile $zip

if (Test-Path $ext) { Remove-Item -Recurse -Force $ext }
Expand-Archive -Path $zip -DestinationPath $ext -Force
Move-Item -Force (Join-Path $ext "opencode.exe") (Join-Path $bin "opencode.exe")
Remove-Item -Force $zip
Remove-Item -Recurse -Force $ext

& (Join-Path $bin "opencode.exe") --version
Write-Host "Pronto! Execute opencode.cmd para abrir o OpenCode."
