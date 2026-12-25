@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Workstation Asset Report - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\asset_report_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\asset_report_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Workstation Asset Report
echo   Category   : 15 - Helpdesk Tools
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Generates an asset inventory report (model, BIOS, CPU, RAM, OS, IP/MAC, disks).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Workstation Asset Report Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 15 - Helpdesk Tools >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Asset Identity (systeminfo) ---
echo [%DATE% %TIME%] --- Asset Identity (systeminfo) --- >> "%LOGFILE%"
systeminfo | findstr /b /c:"Host Name" /c:"OS Name" /c:"OS Version" /c:"Original Install Date" /c:"System Manufacturer" /c:"System Model" /c:"System Type" /c:"BIOS Version" /c:"Total Physical Memory" /c:"Domain" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- BIOS and Baseboard Registry ---
echo [%DATE% %TIME%] --- BIOS and Baseboard Registry --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Processor Details ---
echo [%DATE% %TIME%] --- Processor Details --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0" /v ProcessorNameString > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Network Adapters and MAC Addresses ---
echo [%DATE% %TIME%] --- Network Adapters and MAC Addresses --- >> "%LOGFILE%"
ipconfig /all | findstr /i /c:"adapter" /c:"Description" /c:"Physical Address" /c:"IPv4" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Connected Disk Drives ---
echo [%DATE% %TIME%] --- Connected Disk Drives --- >> "%LOGFILE%"
pnputil /enum-devices /class DiskDrive /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Logical Drives ---
echo [%DATE% %TIME%] --- Logical Drives --- >> "%LOGFILE%"
fsutil fsinfo drives > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Workstation Asset Report completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Workstation Asset Report was cancelled by user.
) else (
    echo   [NOTICE] Workstation Asset Report finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Workstation Asset Report Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%