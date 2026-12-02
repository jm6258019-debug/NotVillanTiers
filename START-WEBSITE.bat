@echo off
title NotVillan Tiers - Local Website
cd /d "%~dp0"
echo ==========================================
echo          NOTVILLAN TIERS WEBSITE
echo ==========================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed.
  echo Install the LTS version from https://nodejs.org/
  echo Then close this window and double-click this file again.
  pause
  exit /b 1
)
if not exist node_modules (
  echo First-time setup: installing website packages...
  call npm install
  if errorlevel 1 (
    echo Package installation failed. Check your internet connection.
    pause
    exit /b 1
  )
)
echo Starting website...
echo When Vite shows Local: http://localhost:5173/
echo Hold Ctrl and click that link, or copy it into Chrome.
call npm run dev
pause
