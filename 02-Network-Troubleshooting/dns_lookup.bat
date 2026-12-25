@echo off
setlocal EnableExtensions DisableDelayedExpansion
title DNS Lookup (nslookup) - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\dns_lookup_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\dns_lookup_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   DNS Lookup (nslookup)
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Resolves a hostname or IP address against the default or specified DNS server.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === DNS Lookup (nslookup) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "TARGET="
set /p "TARGET=Enter hostname or IP address to resolve: "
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
set "DNSSRV="
set /p "DNSSRV=Optional DNS server (press Enter for default): "
if defined DNSSRV (
    echo(%DNSSRV%| findstr /r /c:"^[A-Za-z0-9.:_-][A-Za-z0-9.:_-]*$" >nul 2>&1
    if %errorlevel% neq 0 (
        echo [ERROR] Invalid characters in DNS server value.
        set "EXITCODE=1"
        goto :FINISH
    )
)
echo.
if defined DNSSRV (
    echo --- DNS Lookup: %TARGET% via %DNSSRV% ---
    echo [%DATE% %TIME%] nslookup %TARGET% %DNSSRV% >> "%LOGFILE%"
    nslookup %TARGET% %DNSSRV% > "%TMPFILE%" 2>&1
) else (
    echo --- DNS Lookup: %TARGET% ^(Default DNS^) ---
    echo [%DATE% %TIME%] nslookup %TARGET% >> "%LOGFILE%"
    nslookup %TARGET% > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] DNS Lookup ^(nslookup^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] DNS Lookup ^(nslookup^) was cancelled by user.
) else (
    echo   [NOTICE] DNS Lookup ^(nslookup^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === DNS Lookup (nslookup) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%