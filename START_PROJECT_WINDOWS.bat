@echo off
setlocal
cd /d "%~dp0"
title BhashaBuddy VoiceBridge

echo ==============================================
echo       BhashaBuddy - VoiceBridge Launcher
echo ==============================================

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install Node.js 22.13 LTS or later (SQLite is built in), then run this file again.
  pause
  exit /b 1
)
node -e "if(Number(process.versions.node.split('.')[0])<22)process.exit(1)"
if errorlevel 1 (
  echo This version uses the built-in SQLite module. Please install Node.js 22.13 or later.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo npm was not found. Reinstall Node.js with npm included.
  pause
  exit /b 1
)

if not exist "node_modules\.bin\concurrently.cmd" (
  echo Installing project dependencies. Please wait...
  call npm install
  if errorlevel 1 (
    echo Dependency installation failed. Check your internet connection and try again.
    pause
    exit /b 1
  )
)

echo Starting frontend and backend...
start "BhashaBuddy Dev Servers" /D "%~dp0" cmd /k "npm run dev"
timeout /t 5 /nobreak >nul
start "" "http://localhost:5173"
echo The server terminal is open. Keep it running while using BhashaBuddy.

