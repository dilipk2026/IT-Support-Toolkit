@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Windows Services Status - IT Support Toolkit
color 0A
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
set "LOGFILE=%LOGS_DIR%\services_status_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\services_status_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Windows Services Status
echo   Category   : 04 - System Maintenance
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays key IT support services and all currently running Windows services.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Windows Services Status Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 04 - System Maintenance >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Key Support Services Check ---
echo [%DATE% %TIME%] --- Key Support Services Check --- >> "%LOGFILE%"
sc query wuauserv & sc query bits & sc query spooler & sc query WinDefend & sc query MpsSvc & sc query TermService & sc query Dnscache & sc query Dhcp & sc query EventLog > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- All Running Services (net start) ---
echo [%DATE% %TIME%] --- All Running Services (net start) --- >> "%LOGFILE%"
net start > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
if %CMD_RC% neq 0 (
    echo [WARNING] Command returned exit code %CMD_RC%.
    echo [%DATE% %TIME%] [WARNING] Command returned exit code %CMD_RC%. >> "%LOGFILE%"
    if "%EXITCODE%"=="0" set "EXITCODE=%CMD_RC%"
)
echo.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Windows Services Status completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Windows Services Status was cancelled by user.
) else (
    echo   [NOTICE] Windows Services Status finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Windows Services Status Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%