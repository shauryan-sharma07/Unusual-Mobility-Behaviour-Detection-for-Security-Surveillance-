@echo off
title Second Project - Unusual Mobility Detection (Port 8000)
cd /d "%~dp0"
echo =======================================================
echo Starting Unusual Mobility Behaviour Detection on Port 8000...
echo URL: http://127.0.0.1:8000
echo =======================================================
python run_server.py
pause
