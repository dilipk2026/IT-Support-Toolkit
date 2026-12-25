@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Remote Computer Reachability Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\computer_reachability_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\computer_reachability_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Remote Computer Reachability Check
echo   Category   : 09 - Remote Support
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Tests DNS resolution, ICMP ping, and ARP entry for a target remote workstation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Remote Computer Reachability Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 09 - Remote Support >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TARGET="
set /p "TARGET=Enter remote hostname or IP address: "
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
echo --- Step 1: DNS Resolution ---
echo [%DATE% %TIME%] nslookup %TARGET% >> "%LOGFILE%"
nslookup %TARGET% > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1

echo.
echo --- Step 2: ICMP Ping (4 packets) ---
echo [%DATE% %TIME%] ping -n 4 %TARGET% >> "%LOGFILE%"
ping -n 4 %TARGET% > "%TMPFILE%" 2>&1
set "PING_RC=%ERRORLEVEL%"
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1

echo.
echo --- Step 3: ARP Check ---
arp -a | findstr /i "%TARGET%" > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1

if %PING_RC% equ 0 (
    echo [RESULT] %TARGET% responded to ping.
) else (
    echo [RESULT] %TARGET% did not respond to ping ^(may be offline or blocking ICMP^).
    set "EXITCODE=%PING_RC%"
)

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Remote Computer Reachability Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Remote Computer Reachability Check was cancelled by user.
) else (
    echo   [NOTICE] Remote Computer Reachability Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Remote Computer Reachability Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%