# BloodPDF v0.1.0 installer (Windows PowerShell)
param(
    [string]$Version = "v0.1.0",
    [string]$InstallDir = "$env:LOCALAPPDATA\Programs\BloodPDF"
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$Url = "https://github.com/jastfan/bloodpdf/releases/download/$Version/bloodpdf-windows-x86_64.exe"
$Out = Join-Path $InstallDir "bloodpdf.exe"

Write-Host "Downloading BloodPDF $Version -> $Out"
Invoke-WebRequest -Uri $Url -OutFile $Out
Write-Host "Installed: $Out"
Write-Host "Try: `"$Out`" help"
