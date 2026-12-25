@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Hardware Information Summary - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\hardware_information_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\hardware_information_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Hardware Information Summary
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays CPU, memory, BIOS, motherboard, disk, display, and network hardware summary.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Hardware Information Summary Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- System and Memory Summary ---
echo [%DATE% %TIME%] --- System and Memory Summary --- >> "%LOGFILE%"
systeminfo | findstr /b /c:"Host Name" /c:"System Manufacturer" /c:"System Model" /c:"System Type" /c:"Processor(s)" /c:"BIOS Version" /c:"Total Physical Memory" /c:"Available Physical Memory" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Processor Details ---
echo [%DATE% %TIME%] --- Processor Details --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0" /v ProcessorNameString & reg query "HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0" /v VendorIdentifier > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- BIOS and Motherboard ---
echo [%DATE% %TIME%] --- BIOS and Motherboard --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" /v BaseBoardManufacturer & reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" /v BaseBoardProduct & reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" /v BIOSVersion > "%TMPFILE%" 2>&1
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
echo --- Connected Display Adapters ---
echo [%DATE% %TIME%] --- Connected Display Adapters --- >> "%LOGFILE%"
pnputil /enum-devices /class Display /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Connected Network Adapters ---
echo [%DATE% %TIME%] --- Connected Network Adapters --- >> "%LOGFILE%"
pnputil /enum-devices /class Net /connected > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Hardware Information Summary completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Hardware Information Summary was cancelled by user.
) else (
    echo   [NOTICE] Hardware Information Summary finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Hardware Information Summary Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%