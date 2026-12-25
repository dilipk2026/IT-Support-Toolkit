@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Continuous Ping Monitor - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\continuous_ping_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\continuous_ping_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Continuous Ping Monitor
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Runs continuous ping (-t) until stopped with Ctrl+C.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Continuous Ping Monitor Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TARGET="
set /p "TARGET=Enter hostname or IP for continuous ping: "
if not defined TARGET (
    echo [ERROR] Input cannot be empty.
    echo [%DATE% %TIME%] [ERROR] Empty target input. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
echo(%TARGET%| findstr /r /c:"^[A-Za-z0-9.:_-][A-Za-z0-9.:_-]*$" >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Invalid characters in target name. Use letters, digits, dots, colons, hyphens, or underscores only.
    echo [%DATE% %TIME%] [ERROR] Invalid input rejected. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
echo.
echo [INFO] Starting continuous ping to %TARGET%. Press Ctrl+C to stop.
echo [%DATE% %TIME%] Starting ping -t %TARGET% >> "%LOGFILE%"
echo.
ping -t %TARGET%
echo [%DATE% %TIME%] Continuous ping stopped by user. >> "%LOGFILE%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Continuous Ping Monitor completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Continuous Ping Monitor was cancelled by user.
) else (
    echo   [NOTICE] Continuous Ping Monitor finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Continuous Ping Monitor Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%