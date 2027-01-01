@echo off
cd /d "%~dp0"
echo Fixing catalog paths for 3D Design...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0fix-catalogs.ps1" -dir "%~dp0."
if errorlevel 1 (
  echo Failed. Make sure fix-catalogs.ps1 is in the same folder.
  pause
  exit /b 1
)
echo Starting 3D Design...
start "" "%~dp0kd_app.exe"
