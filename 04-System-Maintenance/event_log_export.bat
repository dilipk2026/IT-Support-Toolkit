@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Export Windows Event Logs (.evtx) - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\event_log_export_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\event_log_export_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Export Windows Event Logs (.evtx)
echo   Category   : 04 - System Maintenance
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Exports System, Application, Setup, and Security (if Admin) event logs to Logs folder.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Export Windows Event Logs (.evtx) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 04 - System Maintenance >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "EXP_DIR=%LOGS_DIR%\EventLogs_%DATESTAMP%_%TIMESTAMP%"
mkdir "%EXP_DIR%" >nul 2>&1
echo Export Directory: %EXP_DIR%
echo.
echo --- Exporting System Log ---
wevtutil epl System "%EXP_DIR%\System.evtx" /ow:true > "%TMPFILE%" 2>&1
set "RC1=%ERRORLEVEL%"
type "%TMPFILE%" >> "%LOGFILE%"
if %RC1% equ 0 (
    echo [OK] System.evtx exported.
) else (
    echo [WARNING] System export exit code %RC1%.
)

echo --- Exporting Application Log ---
wevtutil epl Application "%EXP_DIR%\Application.evtx" /ow:true > "%TMPFILE%" 2>&1
set "RC2=%ERRORLEVEL%"
type "%TMPFILE%" >> "%LOGFILE%"
if %RC2% equ 0 (
    echo [OK] Application.evtx exported.
) else (
    echo [WARNING] Application export exit code %RC2%.
)

echo --- Exporting Setup Log ---
wevtutil epl Setup "%EXP_DIR%\Setup.evtx" /ow:true > "%TMPFILE%" 2>&1
type "%TMPFILE%" >> "%LOGFILE%"
echo [OK] Setup.evtx exported ^(if accessible^).

net session >nul 2>&1
if %errorlevel% neq 0 goto :EVT_NO_ADMIN
echo --- Exporting Security Log [Admin] ---
wevtutil epl Security "%EXP_DIR%\Security.evtx" /ow:true > "%TMPFILE%" 2>&1
set "RC3=%ERRORLEVEL%"
type "%TMPFILE%" >> "%LOGFILE%"
if %RC3% equ 0 (
    echo [OK] Security.evtx exported.
) else (
    echo [WARNING] Security export exit code %RC3%.
)
goto :EVT_DONE
:EVT_NO_ADMIN
echo [INFO] Security.evtx skipped - requires Administrator privileges.
:EVT_DONE
del /f /q "%TMPFILE%" >nul 2>&1
echo [%DATE% %TIME%] Exported logs to %EXP_DIR% >> "%LOGFILE%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Export Windows Event Logs ^(.evtx^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Export Windows Event Logs ^(.evtx^) was cancelled by user.
) else (
    echo   [NOTICE] Export Windows Event Logs ^(.evtx^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Export Windows Event Logs (.evtx) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%