@echo off
setlocal
cd /d "%~dp0"
title BhashaBuddy - Project Checks

where node >nul 2>nul
if errorlevel 1 (
  echo Install Node.js 22.13 LTS or later first.
  pause
  exit /b 1
)

node -e "if(Number(process.versions.node.split('.')[0])<22)process.exit(1)"
if errorlevel 1 (
  echo This version uses the built-in SQLite module. Please install Node.js 22.13 or later.
  pause
  exit /b 1
)

if not exist "node_modules\.bin\vite.cmd" (
  echo Installing project dependencies...
  call npm install
  if errorlevel 1 goto failed
)

echo.
echo Running automated tests...
call npm test
if errorlevel 1 goto failed

echo.
echo Building the frontend for production...
call npm run build
if errorlevel 1 goto failed

echo.
echo All automated tests and production build completed successfully.
pause
exit /b 0

:failed
echo.
echo A check failed. Read the error shown above before submitting the project.
pause
exit /b 1
