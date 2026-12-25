@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Computer Trust Channel Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\computer_trust_check_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\computer_trust_check_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Computer Trust Channel Check
echo   Category   : 13 - Active Directory
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Verifies the Active Directory secure channel using nltest /sc_verify (read-only).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Computer Trust Channel Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 13 - Active Directory >> "%LOGFILE%"
echo. >> "%LOGFILE%"

if not defined USERDNSDOMAIN (
    echo [INFO] This computer does not appear to be joined to an Active Directory domain.
    echo [INFO] Secure channel check skipped. >> "%LOGFILE%"
    goto :FINISH
)
echo --- Secure Channel Query (nltest /sc_query) ---
echo [%DATE% %TIME%] --- Secure Channel Query (nltest /sc_query) --- >> "%LOGFILE%"
nltest /sc_query:%USERDNSDOMAIN% > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Secure Channel Verify (nltest /sc_verify) ---
echo [%DATE% %TIME%] --- Secure Channel Verify (nltest /sc_verify) --- >> "%LOGFILE%"
nltest /sc_verify:%USERDNSDOMAIN% > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo [NOTE] This check is read-only. If trust is broken, escalate to L2/L3 for repair.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Computer Trust Channel Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Computer Trust Channel Check was cancelled by user.
) else (
    echo   [NOTICE] Computer Trust Channel Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Computer Trust Channel Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%