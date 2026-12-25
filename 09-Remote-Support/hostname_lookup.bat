@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Hostname / Reverse DNS Lookup - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\hostname_lookup_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\hostname_lookup_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Hostname / Reverse DNS Lookup
echo   Category   : 09 - Remote Support
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Resolves an IP address or computer name using nslookup and ping -a.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Hostname / Reverse DNS Lookup Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 09 - Remote Support >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TARGET="
set /p "TARGET=Enter hostname or IP address to look up: "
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
echo --- nslookup %TARGET% ---
nslookup %TARGET% > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo --- Reverse/NetBIOS Resolution (ping -a -n 1) ---
ping -a -n 1 %TARGET% > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Hostname / Reverse DNS Lookup completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Hostname / Reverse DNS Lookup was cancelled by user.
) else (
    echo   [NOTICE] Hostname / Reverse DNS Lookup finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Hostname / Reverse DNS Lookup Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%