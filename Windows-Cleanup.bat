@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "Windows-Cleanup-GUI.ps1"
pause
