@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Computer Name and Identity - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\computer_name_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\computer_name_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Computer Name and Identity
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays hostname, NetBIOS computer name, user domain, and DNS domain.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Computer Name and Identity Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Hostname ---
echo [%DATE% %TIME%] --- Hostname --- >> "%LOGFILE%"
hostname > "%TMPFILE%" 2>&1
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
echo --- Environment Identity ---
echo Computer Name : %COMPUTERNAME%
echo User Domain   : %USERDOMAIN%
echo DNS Domain    : %USERDNSDOMAIN%
echo Logon Server  : %LOGONSERVER%
echo Current User  : %USERNAME%
echo Computer Name : %COMPUTERNAME% >> "%LOGFILE%"
echo User Domain   : %USERDOMAIN% >> "%LOGFILE%"
echo DNS Domain    : %USERDNSDOMAIN% >> "%LOGFILE%"
echo Logon Server  : %LOGONSERVER% >> "%LOGFILE%"
echo Current User  : %USERNAME% >> "%LOGFILE%"
echo.
echo --- Active ComputerName Registry ---
echo [%DATE% %TIME%] --- Active ComputerName Registry --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ActiveComputerName" /v ComputerName > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Pending ComputerName Registry ---
echo [%DATE% %TIME%] --- Pending ComputerName Registry --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName" /v ComputerName > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Computer Name and Identity completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Computer Name and Identity was cancelled by user.
) else (
    echo   [NOTICE] Computer Name and Identity finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Computer Name and Identity Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%