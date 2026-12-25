@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Installed RAM and Memory Summary - IT Support Toolkit
color 0B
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
set "LOGFILE=%LOGS_DIR%\installed_ram_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\installed_ram_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Installed RAM and Memory Summary
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays total physical, available physical, and virtual memory figures.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Installed RAM and Memory Summary Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Memory Summary (systeminfo) ---
echo [%DATE% %TIME%] --- Memory Summary (systeminfo) --- >> "%LOGFILE%"
systeminfo | findstr /i /c:"Physical Memory" /c:"Virtual Memory" > "%TMPFILE%" 2>&1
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
echo --- Pagefile Configuration ---
echo [%DATE% %TIME%] --- Pagefile Configuration --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v PagingFiles > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Live Available Memory Counter ---
echo [%DATE% %TIME%] --- Live Available Memory Counter --- >> "%LOGFILE%"
typeperf "\Memory\Available MBytes" "\Memory\Committed Bytes" -sc 1 > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Installed RAM and Memory Summary completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Installed RAM and Memory Summary was cancelled by user.
) else (
    echo   [NOTICE] Installed RAM and Memory Summary finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Installed RAM and Memory Summary Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%