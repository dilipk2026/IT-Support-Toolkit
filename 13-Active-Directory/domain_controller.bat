@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Domain Controller Discovery - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\domain_controller_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\domain_controller_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Domain Controller Discovery
echo   Category   : 13 - Active Directory
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Discovers the logon server and active domain controller using nltest (handles workgroup).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Domain Controller Discovery Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 13 - Active Directory >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo Logon Server : %LOGONSERVER%
echo User Domain  : %USERDOMAIN%
echo DNS Domain   : %USERDNSDOMAIN%
echo.
if not defined USERDNSDOMAIN (
    echo [INFO] Machine does not appear to be joined to an Active Directory domain.
    echo [INFO] Skipped nltest domain queries. >> "%LOGFILE%"
    goto :FINISH
)
echo --- Current Domain Controller (nltest /dsgetdc) ---
echo [%DATE% %TIME%] --- Current Domain Controller (nltest /dsgetdc) --- >> "%LOGFILE%"
nltest /dsgetdc:%USERDNSDOMAIN% > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Domain Controller List (nltest /dclist) ---
echo [%DATE% %TIME%] --- Domain Controller List (nltest /dclist) --- >> "%LOGFILE%"
nltest /dclist:%USERDNSDOMAIN% > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Domain Controller Discovery completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Domain Controller Discovery was cancelled by user.
) else (
    echo   [NOTICE] Domain Controller Discovery finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Domain Controller Discovery Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%