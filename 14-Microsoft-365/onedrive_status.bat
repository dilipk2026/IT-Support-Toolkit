@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Microsoft OneDrive Status - IT Support Toolkit
color 09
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
set "LOGFILE=%LOGS_DIR%\onedrive_status_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\onedrive_status_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Microsoft OneDrive Status
echo   Category   : 14 - Microsoft 365
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks OneDrive running process, version, and sync folder configuration.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Microsoft OneDrive Status Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 14 - Microsoft 365 >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- OneDrive Running Process ---
echo [%DATE% %TIME%] --- OneDrive Running Process --- >> "%LOGFILE%"
tasklist /fi "imagename eq OneDrive.exe" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- OneDrive Registry Configuration ---
echo [%DATE% %TIME%] --- OneDrive Registry Configuration --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\OneDrive" /v Version & reg query "HKCU\Software\Microsoft\OneDrive" /v UserFolder & reg query "HKCU\Software\Microsoft\OneDrive" /v CurrentVersionPath > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- OneDrive Accounts (Paths Only) ---
echo [%DATE% %TIME%] --- OneDrive Accounts (Paths Only) --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\OneDrive\Accounts" /s /v UserFolder > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- OneDrive Executable Check ---
echo [%DATE% %TIME%] --- OneDrive Executable Check --- >> "%LOGFILE%"
if exist "%LOCALAPPDATA%\Microsoft\OneDrive\OneDrive.exe" (dir "%LOCALAPPDATA%\Microsoft\OneDrive\OneDrive.exe") else (if exist "%ProgramFiles%\Microsoft OneDrive\OneDrive.exe" (dir "%ProgramFiles%\Microsoft OneDrive\OneDrive.exe") else (echo [INFO] OneDrive.exe not found in default paths.)) > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Microsoft OneDrive Status completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Microsoft OneDrive Status was cancelled by user.
) else (
    echo   [NOTICE] Microsoft OneDrive Status finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Microsoft OneDrive Status Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%