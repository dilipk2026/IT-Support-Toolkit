@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Security and Antivirus Report - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\security_report_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\security_report_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Security and Antivirus Report
echo   Category   : 08 - Security and Antivirus
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Generates a consolidated security posture report (read-only, no secrets extracted).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Security and Antivirus Report Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 08 - Security and Antivirus >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Security Services ---
echo [%DATE% %TIME%] --- Security Services --- >> "%LOGFILE%"
sc query WinDefend & sc query WdNisSvc & sc query MpsSvc & sc query SecurityHealthService & sc query wscsvc > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Defender Signatures ---
echo [%DATE% %TIME%] --- Defender Signatures --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows Defender\Signature Updates" /v AVSignatureVersion & reg query "HKLM\SOFTWARE\Microsoft\Windows Defender\Signature Updates" /v ASSignatureVersion > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Firewall Profile States ---
echo [%DATE% %TIME%] --- Firewall Profile States --- >> "%LOGFILE%"
netsh advfirewall show allprofiles state > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- UAC Setting ---
echo [%DATE% %TIME%] --- UAC Setting --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Secure Boot State ---
echo [%DATE% %TIME%] --- Secure Boot State --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\SecureBoot\State" /v UEFISecureBootEnabled > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Pending Reboot Keys ---
echo [%DATE% %TIME%] --- Pending Reboot Keys --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending" & reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
net session >nul 2>&1
if %errorlevel% neq 0 goto :SEC_NO_ADMIN
echo --- BitLocker Status [Admin] ---
manage-bde -status > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
goto :FINISH
:SEC_NO_ADMIN
echo [INFO] BitLocker status skipped - requires Administrator privileges.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Security and Antivirus Report completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Security and Antivirus Report was cancelled by user.
) else (
    echo   [NOTICE] Security and Antivirus Report finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Security and Antivirus Report Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%