@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Microsoft Teams Status - IT Support Toolkit
color 09
cls

for %%I in ("%~dp0..") do set "ROOT_DIR=%%~fI"
set "LOGS_DIR=%ROOT_DIR%\Logs"
if not exist "%LOGS_DIR%" mkdir "%LOGS_DIR%" >nul 2>&1

set "DATESTAMP=%DATE%"
set "DATESTAMP=%DATESTAMP:/=-%"
set "DATESTAMP=%DATESTAMP:\=-%"
set "DATESTAMP=%DATESTAMP: =_%"
set "DATESTAMP=%DATESTAMP:,=%"
set "DATESTAMP=%DATESTAMP:.=-%"
set "TIMESTAMP=%TIME:~0,8%"
set "TIMESTAMP=%TIMESTAMP: =0%"
set "TIMESTAMP=%TIMESTAMP::=-%"
set "TIMESTAMP=%TIMESTAMP:.=-%"
set "LOGFILE=%LOGS_DIR%\teams_status_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\teams_status_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Microsoft Teams Status
echo   Category   : 14 - Microsoft 365
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks New Teams and Classic Teams processes, installation folders, and cache locations.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Microsoft Teams Status Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 14 - Microsoft 365 >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- New Teams Process (ms-teams.exe) ---
echo [%DATE% %TIME%] --- New Teams Process (ms-teams.exe) --- >> "%LOGFILE%"
tasklist /fi "imagename eq ms-teams.exe" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Classic Teams Process (Teams.exe) ---
echo [%DATE% %TIME%] --- Classic Teams Process (Teams.exe) --- >> "%LOGFILE%"
tasklist /fi "imagename eq Teams.exe" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- New Teams Package Folder ---
echo [%DATE% %TIME%] --- New Teams Package Folder --- >> "%LOGFILE%"
dir /b "%LOCALAPPDATA%\Packages" 2>nul | findstr /i "MSTeams" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Classic Teams Folder ---
echo [%DATE% %TIME%] --- Classic Teams Folder --- >> "%LOGFILE%"
if exist "%LOCALAPPDATA%\Microsoft\Teams" (dir "%LOCALAPPDATA%\Microsoft\Teams") else (echo [INFO] Classic Teams folder not found.) > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Microsoft Teams Status completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Microsoft Teams Status was cancelled by user.
) else (
    echo   [NOTICE] Microsoft Teams Status finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Microsoft Teams Status Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%