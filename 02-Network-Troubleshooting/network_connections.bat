@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Active Network Connections (netstat) - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\network_connections_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\network_connections_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Active Network Connections (netstat)
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays active TCP/UDP connections and listening ports.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Active Network Connections (netstat) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

net session >nul 2>&1
if %errorlevel% equ 0 (
    echo --- Active Connections with Process Names [Admin] ---
    echo [%DATE% %TIME%] netstat -anob >> "%LOGFILE%"
    netstat -anob > "%TMPFILE%" 2>&1
) else (
    echo --- Active Connections with PIDs [Standard] ---
    echo [INFO] Run as Administrator to include owning executable names.
    echo [%DATE% %TIME%] netstat -ano >> "%LOGFILE%"
    netstat -ano > "%TMPFILE%" 2>&1
)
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
    echo   [SUCCESS] Active Network Connections ^(netstat^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Active Network Connections ^(netstat^) was cancelled by user.
) else (
    echo   [NOTICE] Active Network Connections ^(netstat^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Active Network Connections (netstat) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%