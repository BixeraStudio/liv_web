@echo off
title The Daily Cafe & Bistro - Local Server
cd /d "%~dp0"
set "PATH=C:\Program Files\nodejs;%PATH%"
echo Starting The Daily Cafe & Bistro server on http://localhost:3000 ...
start "" http://localhost:3000
node server/index.js
pause
