@echo off
setlocal EnableExtensions DisableDelayedExpansion
title DISM Component Store Health Check - IT Support Toolkit
color 0A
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
set "LOGFILE=%LOGS_DIR%\dism_health_check_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\dism_health_check_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   DISM Component Store Health Check
echo   Category   : 04 - System Maintenance
echo   Elevation  : Yes (Administrator)
echo ================================================================================
echo   Description: Checks Windows image health using DISM /CheckHealth and /ScanHealth.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === DISM Component Store Health Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 04 - System Maintenance >> "%LOGFILE%"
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
echo --- DISM CheckHealth ---
echo [%DATE% %TIME%] --- DISM CheckHealth --- >> "%LOGFILE%"
dism /Online /Cleanup-Image /CheckHealth > "%TMPFILE%" 2>&1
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
echo --- Running DISM /ScanHealth (this may take several minutes) ---
echo [%DATE% %TIME%] DISM /Online /Cleanup-Image /ScanHealth >> "%LOGFILE%"
dism /Online /Cleanup-Image /ScanHealth
set "CMD_RC=%ERRORLEVEL%"
echo [%DATE% %TIME%] DISM /ScanHealth exit code: %CMD_RC% >> "%LOGFILE%"
if %CMD_RC% neq 0 set "EXITCODE=%CMD_RC%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] DISM Component Store Health Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] DISM Component Store Health Check was cancelled by user.
) else (
    echo   [NOTICE] DISM Component Store Health Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === DISM Component Store Health Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%