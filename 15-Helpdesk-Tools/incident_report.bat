@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Create Helpdesk Incident Report - IT Support Toolkit
color 0F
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
set "LOGFILE=%LOGS_DIR%\incident_report_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\incident_report_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Create Helpdesk Incident Report
echo   Category   : 15 - Helpdesk Tools
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Captures ticket metadata interactively plus system snapshot into a formatted report.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Create Helpdesk Incident Report Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 15 - Helpdesk Tools >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TICKET_ID="
set "ENGINEER="
set "ISSUE="
set "STEPS="
set "STATUS="
set /p "TICKET_ID=Ticket / Incident ID   : "
set /p "ENGINEER=Support Engineer Name  : "
set /p "ISSUE=Issue Summary          : "
set /p "STEPS=Actions / Steps Taken  : "
set /p "STATUS=Status (Open/Resolved/Escalated): "

echo.
echo --- Generating Incident Report ---
(
    echo ====================================================================
    echo   HELPDESK INCIDENT REPORT
    echo ====================================================================
    echo Date / Time     : !DATE! !TIME!
    echo Ticket ID       : !TICKET_ID!
    echo Engineer        : !ENGINEER!
    echo Computer Name   : !COMPUTERNAME!
    echo Affected User   : !USERDOMAIN!\!USERNAME!
    echo Issue Summary   : !ISSUE!
    echo Actions Taken   : !STEPS!
    echo Status          : !STATUS!
    echo.
    echo --- System Snapshot ---
    systeminfo | findstr /b /c:"OS Name" /c:"OS Version" /c:"System Manufacturer" /c:"System Model" /c:"Total Physical Memory" /c:"System Boot Time" /c:"Domain"
    echo.
    echo --- Network Snapshot ---
    ipconfig | findstr /i /c:"IPv4" /c:"Default Gateway"
    echo ====================================================================
) > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Create Helpdesk Incident Report completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Create Helpdesk Incident Report was cancelled by user.
) else (
    echo   [NOTICE] Create Helpdesk Incident Report finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Create Helpdesk Incident Report Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%