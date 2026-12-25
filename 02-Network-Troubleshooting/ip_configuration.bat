@echo off
setlocal EnableExtensions DisableDelayedExpansion
title IP Configuration (ipconfig /all) - IT Support Toolkit
color 03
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
set "LOGFILE=%LOGS_DIR%\ip_configuration_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\ip_configuration_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   IP Configuration (ipconfig /all)
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays full TCP/IP configuration for all network adapters.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === IP Configuration (ipconfig /all) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Full IP Configuration ---
echo [%DATE% %TIME%] --- Full IP Configuration --- >> "%LOGFILE%"
ipconfig /all > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] IP Configuration ^(ipconfig /all^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] IP Configuration ^(ipconfig /all^) was cancelled by user.
) else (
    echo   [NOTICE] IP Configuration ^(ipconfig /all^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === IP Configuration (ipconfig /all) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%