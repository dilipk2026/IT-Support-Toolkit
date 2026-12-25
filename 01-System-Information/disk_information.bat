@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Disk and Drive Information - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\disk_information_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\disk_information_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Disk and Drive Information
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Lists logical drives, volume labels, disk hardware devices, and partition info (if Admin).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Disk and Drive Information Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Available Logical Drives ---
echo [%DATE% %TIME%] --- Available Logical Drives --- >> "%LOGFILE%"
fsutil fsinfo drives > "%TMPFILE%" 2>&1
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
echo --- Volume Details ---
echo [%DATE% %TIME%] --- Volume Details --- >> "%LOGFILE%"
for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist %%D:\ (
        echo [Drive %%D:]
        echo [Drive %%D:] >> "%LOGFILE%"
        vol %%D: > "%TMPFILE%" 2>&1
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        dir %%D:\ 2>&1 | findstr /i "bytes free" > "%TMPFILE%"
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        del /f /q "%TMPFILE%" >nul 2>&1
        echo.
    )
)
echo --- Physical Disk Devices (PnP) ---
echo [%DATE% %TIME%] --- Physical Disk Devices (PnP) --- >> "%LOGFILE%"
pnputil /enum-devices /class DiskDrive /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
net session >nul 2>&1
if %errorlevel% neq 0 goto :DISK_NO_ADMIN
echo --- DiskPart Read-Only Summary [Admin] ---
echo [%DATE% %TIME%] --- DiskPart Read-Only Summary --- >> "%LOGFILE%"
(
    echo list disk
    echo list volume
) | diskpart > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
goto :FINISH
:DISK_NO_ADMIN
echo [INFO] Run as Administrator to include DiskPart disk/volume partition tables.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Disk and Drive Information completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Disk and Drive Information was cancelled by user.
) else (
    echo   [NOTICE] Disk and Drive Information finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Disk and Drive Information Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%