@echo off
setlocal EnableExtensions DisableDelayedExpansion
title System File Checker (sfc /scannow) - IT Support Toolkit
color 0A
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
set "LOGFILE=%LOGS_DIR%\sfc_scan_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\sfc_scan_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   System File Checker (sfc /scannow)
echo   Category   : 04 - System Maintenance
echo   Elevation  : Yes (Administrator)
echo ================================================================================
echo   Description: Scans and repairs protected Windows system files. Requires Administrator.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === System File Checker (sfc /scannow) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 04 - System Maintenance >> "%LOGFILE%"
echo. >> "%LOGFILE%"

net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Administrator privileges are required for this utility.
    echo         Right-click the script or toolkit and select "Run as administrator".
    echo [%DATE% %TIME%] [ERROR] Administrator privileges required. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
set "CONFIRM="
set /p "CONFIRM=Run sfc /scannow? This may take 5-15 minutes. (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] Running sfc /scannow >> "%LOGFILE%"
sfc /scannow
set "EXITCODE=%ERRORLEVEL%"
echo [%DATE% %TIME%] sfc /scannow exited with code %EXITCODE% >> "%LOGFILE%"
echo.
echo [INFO] For detailed SFC results, review %SystemRoot%\Logs\CBS\CBS.log.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] System File Checker ^(sfc /scannow^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] System File Checker ^(sfc /scannow^) was cancelled by user.
) else (
    echo   [NOTICE] System File Checker ^(sfc /scannow^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === System File Checker (sfc /scannow) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%