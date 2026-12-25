@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Windows Version Details - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\windows_version_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\windows_version_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Windows Version Details
echo   Category   : 01 - System Information
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays Windows edition, version, build, UBR, and install date from CMD and Registry.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Windows Version Details Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 01 - System Information >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- CMD Version String ---
echo [%DATE% %TIME%] --- CMD Version String --- >> "%LOGFILE%"
ver > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Product Name ---
echo [%DATE% %TIME%] --- Product Name --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ProductName > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Edition ID ---
echo [%DATE% %TIME%] --- Edition ID --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v EditionID > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- DisplayVersion / ReleaseId ---
reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v DisplayVersion > "%TMPFILE%" 2>&1
if %errorlevel% equ 0 (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
) else (
    reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ReleaseId > "%TMPFILE%" 2>&1
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
)
del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo --- Current Build and UBR ---
echo [%DATE% %TIME%] --- Current Build and UBR --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuild & reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v UBR & reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v BuildLabEx > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- OS Summary (systeminfo) ---
echo [%DATE% %TIME%] --- OS Summary (systeminfo) --- >> "%LOGFILE%"
systeminfo | findstr /b /c:"OS Name" /c:"OS Version" /c:"OS Manufacturer" /c:"OS Configuration" /c:"OS Build Type" /c:"Original Install Date" /c:"System Type" > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Windows Version Details completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Windows Version Details was cancelled by user.
) else (
    echo   [NOTICE] Windows Version Details finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Windows Version Details Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%