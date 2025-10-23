@echo off
title Launch Roblox (High Priority) — safe performance helper

echo This script will LAUNCH Roblox with HIGH CPU priority.
echo It does NOT bypass or unlock Roblox FPS limits — it only may improve performance.
echo.

rem Ask user for the full path to RobloxPlayerLauncher.exe
set /p ROBLOX_PATH=Enter full path to RobloxPlayerLauncher.exe (or drag the file here and press Enter): 

if "%ROBLOX_PATH%"=="" (
  echo No path entered. Exiting.
  pause
  exit /b 1
)

if not exist "%ROBLOX_PATH%" (
  echo File not found: "%ROBLOX_PATH%"
  echo Make sure you pasted the full path, for example:
  echo C:\Users\%USERNAME%\AppData\Local\Roblox\Versions\version-123456\RobloxPlayerLauncher.exe
  pause
  exit /b 1
)

echo Launching Roblox with HIGH priority...
powershell -Command "Start-Process -FilePath '%ROBLOX_PATH%' -WindowStyle Normal -Priority High"

echo Launched. Give Roblox a few seconds to open.
echo -------------------------------------------------------
echo Helpful tips (safe) to further improve FPS:
echo  - In Roblox menu: Settings -> Graphics Mode = Manual, lower Graphics Quality
echo  - Close background apps (browsers, video, downloads)
echo  - Set Windows Power Plan to High performance (Power Options)
echo  - Update your GPU drivers (NVIDIA/AMD/Intel)
echo  - Use fullscreen, reduce resolution or render scale if needed
echo -------------------------------------------------------
pause