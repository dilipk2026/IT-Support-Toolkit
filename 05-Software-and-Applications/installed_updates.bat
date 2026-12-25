@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Installed Windows Updates - IT Support Toolkit
color 0F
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
set "LOGFILE=%LOGS_DIR%\installed_updates_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\installed_updates_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Installed Windows Updates
echo   Category   : 05 - Software and Applications
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays installed hotfixes/KBs via systeminfo and DISM packages (when Admin).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Installed Windows Updates Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 05 - Software and Applications >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Installed Hotfixes (systeminfo) ---
echo [%DATE% %TIME%] --- Installed Hotfixes (systeminfo) --- >> "%LOGFILE%"
systeminfo | findstr /i /c:"Hotfix(s)" /c:"KB" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
net session >nul 2>&1
if %errorlevel% neq 0 goto :UPD_NO_ADMIN
echo --- DISM Installed Update Packages [Admin] ---
echo [%DATE% %TIME%] dism /online /get-packages /format:table >> "%LOGFILE%"
dism /online /get-packages /format:table > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
goto :FINISH
:UPD_NO_ADMIN
echo [INFO] Run as Administrator for complete DISM package table.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Installed Windows Updates completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Installed Windows Updates was cancelled by user.
) else (
    echo   [NOTICE] Installed Windows Updates finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Installed Windows Updates Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%