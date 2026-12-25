@echo off
setlocal EnableExtensions DisableDelayedExpansion
title AD Domain Connectivity Test - IT Support Toolkit
color 0D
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
set "LOGFILE=%LOGS_DIR%\domain_connectivity_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\domain_connectivity_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   AD Domain Connectivity Test
echo   Category   : 13 - Active Directory
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Tests AD DNS discovery, Netlogon service, and domain controller reachability.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === AD Domain Connectivity Test Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 13 - Active Directory >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Netlogon Service Status ---
echo [%DATE% %TIME%] --- Netlogon Service Status --- >> "%LOGFILE%"
sc query Netlogon > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Time Service (W32Time) ---
echo [%DATE% %TIME%] --- Time Service (W32Time) --- >> "%LOGFILE%"
sc query W32Time > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Domain Info ---
echo [%DATE% %TIME%] --- Domain Info --- >> "%LOGFILE%"
net config workstation > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Kerberos Tickets Summary (klist) ---
echo [%DATE% %TIME%] --- Kerberos Tickets Summary (klist) --- >> "%LOGFILE%"
klist > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
if not defined USERDNSDOMAIN (
    echo [INFO] No USERDNSDOMAIN defined - workstation may be in a Workgroup.
    goto :FINISH
)
echo --- nltest /dsgetdc Check ---
echo [%DATE% %TIME%] --- nltest /dsgetdc Check --- >> "%LOGFILE%"
nltest /dsgetdc:%USERDNSDOMAIN% /force > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] AD Domain Connectivity Test completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] AD Domain Connectivity Test was cancelled by user.
) else (
    echo   [NOTICE] AD Domain Connectivity Test finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === AD Domain Connectivity Test Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%