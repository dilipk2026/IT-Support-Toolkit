@echo off
setlocal EnableExtensions DisableDelayedExpansion
title IT Support Toolkit - Launcher
color 0B
cls

set "ROOT_DIR=%~dp0"
if "%ROOT_DIR:~-1%"=="\" set "ROOT_DIR=%ROOT_DIR:~0,-1%"
set "LOGS_DIR=%ROOT_DIR%\Logs"
if not exist "%LOGS_DIR%" mkdir "%LOGS_DIR%" >nul 2>&1

:CHECK_ADMIN
set "ADMIN_STATUS=STANDARD USER"
net session >nul 2>&1
if %errorlevel% equ 0 set "ADMIN_STATUS=ADMINISTRATOR"

:MENU
color 0B
title IT Support Toolkit - Launcher [%ADMIN_STATUS%]
cls
echo ================================================================================
echo                        WINDOWS IT SUPPORT TOOLKIT
echo               100%% Pure Batch (.bat) - L1 / L2 / L3 Edition
echo ================================================================================
echo   Computer   : %COMPUTERNAME%     User: %USERDOMAIN%\%USERNAME%
echo   Privileges : [%ADMIN_STATUS%]
echo   Root Path  : %ROOT_DIR%
echo   Logs Path  : %LOGS_DIR%
echo ================================================================================
echo.
echo   [1] Launch Interactive Menu GUI (IT-Support-GUI.bat)
echo   [2] Generate Full Diagnostic Report
echo   [3] Copy Computer Details to Clipboard
echo   [4] Open Logs Folder
echo   [5] View Logs and Reports Summary
echo   [6] About / Administrator Instructions
echo   [X] Exit
echo.
if /i "%ADMIN_STATUS%"=="STANDARD USER" (
    echo   [NOTE] Running as Standard User. Some tools require "Run as administrator".
    echo.
)
set "CHOICE="
set /p "CHOICE=Select an option: "

if "%CHOICE%"=="1" goto :RUN_GUI
if "%CHOICE%"=="2" goto :RUN_FULL
if "%CHOICE%"=="3" goto :RUN_CLIP
if "%CHOICE%"=="4" goto :OPEN_LOGS
if "%CHOICE%"=="5" goto :RUN_SUMMARY
if "%CHOICE%"=="6" goto :ABOUT
if /i "%CHOICE%"=="X" goto :END
echo.
echo [ERROR] Invalid selection. Please enter 1-6 or X.
timeout /t 2 >nul 2>&1
goto :MENU

:RUN_GUI
if not exist "%ROOT_DIR%\IT-Support-GUI.bat" (
    color 0C
    echo [ERROR] Missing IT-Support-GUI.bat in %ROOT_DIR%
    pause
    goto :MENU
)
call "%ROOT_DIR%\IT-Support-GUI.bat"
goto :MENU

:RUN_FULL
if not exist "%ROOT_DIR%\10-Logs-and-Reports\generate_full_report.bat" (
    color 0C
    echo [ERROR] Missing 10-Logs-and-Reports\generate_full_report.bat
    pause
    goto :MENU
)
call "%ROOT_DIR%\10-Logs-and-Reports\generate_full_report.bat"
goto :MENU

:RUN_CLIP
if not exist "%ROOT_DIR%\15-Helpdesk-Tools\copy_computer_details.bat" (
    color 0C
    echo [ERROR] Missing 15-Helpdesk-Tools\copy_computer_details.bat
    pause
    goto :MENU
)
call "%ROOT_DIR%\15-Helpdesk-Tools\copy_computer_details.bat"
goto :MENU

:OPEN_LOGS
if exist "%LOGS_DIR%" (
    start "" explorer.exe "%LOGS_DIR%"
) else (
    echo [ERROR] Logs folder could not be found.
    pause
)
goto :MENU

:RUN_SUMMARY
if not exist "%ROOT_DIR%\10-Logs-and-Reports\report_summary.bat" (
    color 0C
    echo [ERROR] Missing 10-Logs-and-Reports\report_summary.bat
    pause
    goto :MENU
)
call "%ROOT_DIR%\10-Logs-and-Reports\report_summary.bat"
goto :MENU

:ABOUT
cls
color 0F
echo ================================================================================
echo   ABOUT - WINDOWS IT SUPPORT TOOLKIT (100%% BAT-ONLY)
echo ================================================================================
echo   Technology   : Pure Windows Batch (.bat) and built-in Windows utilities ONLY.
echo   No External  : No PowerShell, Python, VBScript, JS, HTML, or WMI scripts.
echo   Compatible   : Windows 10 and Windows 11 (Portable via %%~dp0 paths).
echo   Logging      : All actions and outputs are logged under Logs\.
echo.
echo   How to run as Administrator:
echo     Right-click IT-Support-Toolkit.bat or IT-Support-GUI.bat and choose
echo     "Run as administrator". The toolkit never elevates silently.
echo.
echo   Safety:
echo     - Never extracts Wi-Fi passwords, credentials, or product keys.
echo     - Never disables Microsoft Defender or Windows Firewall.
echo     - Always prompts for confirmation before destructive/power actions.
echo ================================================================================
echo.
pause
goto :MENU

:END
color 07
exit /b 0