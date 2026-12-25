@echo off
setlocal EnableExtensions DisableDelayedExpansion
title System Serial and Asset Identifiers - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\serial_number_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\serial_number_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   System Serial and Asset Identifiers
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks system manufacturer, model, SKU, and SMBIOS/OEM registry fields without WMI scripts.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === System Serial and Asset Identifiers Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- BIOS and System Identification (Registry) ---
echo [%DATE% %TIME%] --- BIOS and System Identification (Registry) --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- OEM Information (if present) ---
echo [%DATE% %TIME%] --- OEM Information (if present) --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Hardware Config SystemInformation (if present) ---
echo [%DATE% %TIME%] --- Hardware Config SystemInformation (if present) --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\SystemInformation" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo [NOTE] Windows does not always expose the chassis serial number in the registry.
echo        For OEM serial/service tag verification, check the chassis label, BIOS/UEFI,
echo        or open System Information (msinfo32.exe).
echo [NOTE] Non-WMI serial lookup uses BIOS/SystemInformation registry keys. >> "%LOGFILE%"
set "OPEN_MSINFO="
set /p "OPEN_MSINFO=Open System Information (msinfo32.exe) now? (Y/N): "
if /i "%OPEN_MSINFO%"=="Y" (
    start "" msinfo32.exe
    echo [%DATE% %TIME%] Launched msinfo32.exe >> "%LOGFILE%"
)

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] System Serial and Asset Identifiers completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] System Serial and Asset Identifiers was cancelled by user.
) else (
    echo   [NOTICE] System Serial and Asset Identifiers finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === System Serial and Asset Identifiers Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%