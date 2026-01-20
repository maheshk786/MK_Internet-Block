@echo off

:: Relaunch as admin if not already
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -WindowStyle Hidden -Command ^
      "Start-Process '%~f0' -Verb RunAs"
    exit
)

:: Run PowerShell UI (hidden console)
powershell.exe ^
  -NoProfile ^
  -ExecutionPolicy Bypass ^
  -WindowStyle Hidden ^
  -File "%~dp0MK_InternetBlocker.ps1"

exit
