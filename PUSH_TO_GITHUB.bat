@echo off
title Push Surveillance Project to GitHub
cd /d "%~dp0"
set "PATH=%~dp0..\tools\git\cmd;%PATH%"

echo ======================================================================
echo  Uploading: Unusual Mobility Behaviour Detection
echo  Target:    https://github.com/shauryan-sharma07/Unusual-Mobility-Behaviour-Detection-for-Security-Surveillance-
echo ======================================================================
echo.

git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ======================================================================
    echo  SUCCESS! Your project has been uploaded to GitHub!
    echo  Repository: https://github.com/shauryan-sharma07/Unusual-Mobility-Behaviour-Detection-for-Security-Surveillance-
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo  Authentication note:
    echo  If Git asks for credentials:
    echo    - Username: shauryan-sharma07
    echo    - Password: Use a GitHub Personal Access Token (PAT)
    echo  Or sign in via browser when prompted.
    echo ======================================================================
)
echo.
pause
