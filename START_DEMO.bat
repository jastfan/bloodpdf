@echo off
title BloodPDF Studio
setlocal
cd /d "%~dp0"
if exist "bloodpdf.exe" (
    set "BIN=bloodpdf.exe"
) else (
    echo bloodpdf.exe not found. Build with: blood build bloodpdf.main -o bloodpdf.exe
    pause
    exit /b 1
)
echo Starting BloodPDF Studio on http://127.0.0.1:8790/__ui ...
start "" "http://127.0.0.1:8790/__ui"
"%BIN%" serve --port 8790
