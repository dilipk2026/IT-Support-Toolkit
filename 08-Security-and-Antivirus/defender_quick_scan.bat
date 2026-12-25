@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Microsoft Defender Quick Scan - IT Support Toolkit
color 0E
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
set "LOGFILE=%LOGS_DIR%\defender_quick_scan_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\defender_quick_scan_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Microsoft Defender Quick Scan
echo   Category   : 08 - Security and Antivirus
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Runs a Microsoft Defender quick scan using built-in MpCmdRun.exe after confirmation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Microsoft Defender Quick Scan Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 08 - Security and Antivirus >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "MPCMD="
for /f "delims=" %%F in ('dir /b /s /o:-n "%ProgramData%\Microsoft\Windows Defender\Platform\MpCmdRun.exe" 2^>nul') do (
    if not defined MPCMD set "MPCMD=%%F"
)
if not defined MPCMD (
    if exist "%ProgramFiles%\Windows Defender\MpCmdRun.exe" set "MPCMD=%ProgramFiles%\Windows Defender\MpCmdRun.exe"
)
if not defined MPCMD (
    echo [ERROR] MpCmdRun.exe was not found on this system.
    echo         Microsoft Defender may be disabled or replaced by third-party antivirus.
    echo [%DATE% %TIME%] [ERROR] MpCmdRun.exe not found. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
echo Defender CLI located: %MPCMD%
echo.
set "CONFIRM="
set /p "CONFIRM=Start a Microsoft Defender Quick Scan now? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] Running "%MPCMD%" -Scan -ScanType 1 >> "%LOGFILE%"
"%MPCMD%" -Scan -ScanType 1
set "EXITCODE=%ERRORLEVEL%"
echo [%DATE% %TIME%] Scan exit code: %EXITCODE% >> "%LOGFILE%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Microsoft Defender Quick Scan completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Microsoft Defender Quick Scan was cancelled by user.
) else (
    echo   [NOTICE] Microsoft Defender Quick Scan finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Microsoft Defender Quick Scan Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%