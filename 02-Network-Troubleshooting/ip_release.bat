@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Release IP Address - IT Support Toolkit
color 0C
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
set "LOGFILE=%LOGS_DIR%\ip_release_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\ip_release_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Release IP Address
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : Yes (Administrator)
echo ================================================================================
echo   Description: Releases DHCP IPv4 address(es). Disconnects active network sessions.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Release IP Address Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Administrator privileges are required for this utility.
    echo         Right-click the script or toolkit and select "Run as administrator".
    echo [%DATE% %TIME%] [ERROR] Administrator privileges required. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
echo [WARNING] Releasing IP addresses will temporarily interrupt network connectivity.
echo           Do NOT run this over a remote desktop session unless you have local access.
echo.
set "CONFIRM="
set /p "CONFIRM=Release DHCP IPv4 address on all adapters? (Type YES to continue, anything else to cancel): "
if /i not "%CONFIRM%"=="YES" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo --- Current IP Summary (Before Release) ---
echo [%DATE% %TIME%] --- Current IP Summary (Before Release) --- >> "%LOGFILE%"
ipconfig > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Releasing IP Addresses ---
echo [%DATE% %TIME%] --- Releasing IP Addresses --- >> "%LOGFILE%"
ipconfig /release > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Release IP Address completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Release IP Address was cancelled by user.
) else (
    echo   [NOTICE] Release IP Address finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Release IP Address Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%