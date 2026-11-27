@echo off
chcp 65001 >nul
title WriteWise Local Agent
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is required.
  pause
  exit /b 1
)

start "" http://127.0.0.1:4180
node server\agent-bridge.js

pause
