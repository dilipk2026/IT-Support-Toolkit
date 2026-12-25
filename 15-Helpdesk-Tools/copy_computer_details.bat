@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Copy Computer Details to Clipboard - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\copy_computer_details_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\copy_computer_details_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Copy Computer Details to Clipboard
echo   Category   : 15 - Helpdesk Tools
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Collects key workstation specs and copies them directly to the clipboard via clip.exe.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Copy Computer Details to Clipboard Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 15 - Helpdesk Tools >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "CLIPFILE=%LOGS_DIR%\clip_details_%DATESTAMP%_%TIMESTAMP%.txt"
(
    echo === Workstation Summary ===
    echo Computer Name : %COMPUTERNAME%
    echo User          : %USERDOMAIN%\%USERNAME%
    echo DNS Domain    : %USERDNSDOMAIN%
    echo Architecture  : %PROCESSOR_ARCHITECTURE%
    echo CPUs          : %NUMBER_OF_PROCESSORS%
    echo Date/Time     : %DATE% %TIME%
    echo.
    systeminfo | findstr /b /c:"OS Name" /c:"OS Version" /c:"System Manufacturer" /c:"System Model" /c:"BIOS Version" /c:"Total Physical Memory" /c:"Available Physical Memory" /c:"System Boot Time"
    echo.
    echo --- IPv4 Addresses ---
    ipconfig | findstr /i /c:"IPv4" /c:"Default Gateway"
) > "%CLIPFILE%" 2>&1

type "%CLIPFILE%"
type "%CLIPFILE%" >> "%LOGFILE%"
type "%CLIPFILE%" | clip
set "CMD_RC=%ERRORLEVEL%"
del /f /q "%CLIPFILE%" >nul 2>&1
if %CMD_RC% equ 0 (
    echo.
    echo [OK] Computer details copied to clipboard. Press Ctrl+V to paste into your ticket.
) else (
    echo [WARNING] Could not copy to clipboard ^(Exit Code %CMD_RC%^).
    set "EXITCODE=%CMD_RC%"
)

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Copy Computer Details to Clipboard completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Copy Computer Details to Clipboard was cancelled by user.
) else (
    echo   [NOTICE] Copy Computer Details to Clipboard finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Copy Computer Details to Clipboard Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%