# Changelog

All notable changes to the **Windows IT Support Toolkit (100% BAT-Only)** are documented in this file.

## [1.0.0] - 2026-12-25

### Added
- Complete 100% pure Windows Batch (`.bat`) project structure with 15 categories and `Logs\` directory.
- Root entrypoints:
  - `IT-Support-Toolkit.bat` quick launcher menu.
  - `IT-Support-GUI.bat` full color-coded CMD interface with numbered navigation (01-15), tool descriptions, `[ADMIN]` tags, keyword search across all 110 utilities, execution status tracking, administrator status bar, and safe return to previous menus.
- 110 standalone utility scripts across:
  - `01-System-Information` (10 scripts)
  - `02-Network-Troubleshooting` (15 scripts)
  - `03-Disk-and-Storage` (7 scripts)
  - `04-System-Maintenance` (9 scripts)
  - `05-Software-and-Applications` (7 scripts)
  - `06-User-and-Account-Management` (7 scripts)
  - `07-Printer-and-Peripheral` (7 scripts)
  - `08-Security-and-Antivirus` (7 scripts)
  - `09-Remote-Support` (5 scripts)
  - `10-Logs-and-Reports` (5 scripts)
  - `11-Hardware-Diagnostics` (8 scripts)
  - `12-Windows-Troubleshooting` (5 scripts)
  - `13-Active-Directory` (5 scripts)
  - `14-Microsoft-365` (5 scripts)
  - `15-Helpdesk-Tools` (8 scripts)
- Automatic timestamped logging under `Logs\`, `/nopause` optional flag, strict ASCII + CRLF formatting, and `%~dp0` relative portability.
- Strict compliance with no PowerShell, Python, JavaScript, HTML, VBScript (`slmgr.vbs`), WMI scripts (`wmic`), or third-party utilities.
- Safety controls: explicit `net session` elevation checks without auto-elevation, confirmation prompts for destructive/power actions, input allowlist validation for host/search prompts, and zero password/key extraction.
- Comprehensive `README.md` with full documentation, compatibility notes (Windows 10/11), troubleshooting, security notes, limitations, and L1/L2/L3 usage guide.
