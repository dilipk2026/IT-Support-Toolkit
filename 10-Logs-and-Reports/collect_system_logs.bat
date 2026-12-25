@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Collect System Diagnostic Logs - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\collect_system_logs_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\collect_system_logs_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Collect System Diagnostic Logs
echo   Category   : 10 - Logs and Reports
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Collects systeminfo, services, drivers, processes, and recent critical event logs.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Collect System Diagnostic Logs Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 10 - Logs and Reports >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- System Information ---
echo [%DATE% %TIME%] --- System Information --- >> "%LOGFILE%"
systeminfo > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Running Services ---
echo [%DATE% %TIME%] --- Running Services --- >> "%LOGFILE%"
net start > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Installed Drivers ---
echo [%DATE% %TIME%] --- Installed Drivers --- >> "%LOGFILE%"
driverquery /fo table > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Running Processes ---
echo [%DATE% %TIME%] --- Running Processes --- >> "%LOGFILE%"
tasklist /fo table > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Recent System Errors (Top 25) ---
echo [%DATE% %TIME%] --- Recent System Errors (Top 25) --- >> "%LOGFILE%"
wevtutil qe System /q:"*[System[(Level=1 or Level=2)]]" /c:25 /f:text /rd:true > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Recent Application Errors (Top 25) ---
echo [%DATE% %TIME%] --- Recent Application Errors (Top 25) --- >> "%LOGFILE%"
wevtutil qe Application /q:"*[System[(Level=1 or Level=2)]]" /c:25 /f:text /rd:true > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Collect System Diagnostic Logs completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Collect System Diagnostic Logs was cancelled by user.
) else (
    echo   [NOTICE] Collect System Diagnostic Logs finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Collect System Diagnostic Logs Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%