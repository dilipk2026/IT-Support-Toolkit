@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Traceroute Test (tracert) - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\tracert_test_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\tracert_test_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Traceroute Test (tracert)
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Traces network hops to a destination host or IP address.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Traceroute Test (tracert) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TARGET="
set /p "TARGET=Enter hostname or IP to trace: "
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
set "HOPS="
set /p "HOPS=Maximum hops (1-64, default: 30): "
if not defined HOPS set "HOPS=30"
echo(%HOPS%| findstr /r /c:"^[0-9][0-9]*$" >nul 2>&1
if %errorlevel% neq 0 set "HOPS=30"
echo.
echo --- Running: tracert -h %HOPS% %TARGET% ---
echo [%DATE% %TIME%] tracert -h %HOPS% %TARGET% >> "%LOGFILE%"
tracert -h %HOPS% %TARGET% > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
if %CMD_RC% neq 0 set "EXITCODE=%CMD_RC%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Traceroute Test ^(tracert^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Traceroute Test ^(tracert^) was cancelled by user.
) else (
    echo   [NOTICE] Traceroute Test ^(tracert^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Traceroute Test (tracert) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%