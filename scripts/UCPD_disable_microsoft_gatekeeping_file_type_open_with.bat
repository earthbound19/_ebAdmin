:: ============================================================
:: DESCRIPTION
::   Disables the Windows UserChoice Protection Driver (UCPD) so
::   that trusted applications can set their own default file
::   associations directly, instead of Windows blocking the change.
::   To revert changes from this (enable UCPD), see:
::     UCPD_enable_microsoft_gatekeeping_file_type_open_with.bat
::
:: DEPENDENCIES
::   - Windows 10 (build 19045.3030+) or Windows 11 (22H2+)
::   - Administrator privileges (this script self-elevates via UAC)
::   - Built-in tools only: sc, schtasks, reg, shutdown
::   - A reboot is required for the change to take effect
::
:: USAGE
::   Double-click this file. Approve the UAC prompt if shown.
::   Answer the confirmation prompt, then choose whether to reboot.
::
::   VERIFY (after reboot - run in any Command Prompt):
::     1) sc query UCPD
::        Expected: STATE: 1 STOPPED  or  FAILED 1058
::        (a disabled service cannot start; "4 RUNNING" after a reboot
::        means the disable did NOT take - re-run this script as admin)
::
::     2) schtasks /Query /TN "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity"
::        Expected: "Disabled"
::        (some builds have no such task - a "not found" error is OK)
::
::     3) reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableUCPD
::        Expected: EnableUCPD  REG_DWORD  0x0
::
::     4) driverquery | findstr /i UCPD
::        Expected: no output  (UCPD.sys not loaded = protection off)
:: ============================================================
:: CODE
@echo off
setlocal

title Disable UCPD - UserChoice Protection Driver

:: ---------------------------------------------------------------
:: Admin check: "net session" only succeeds with elevated rights.
:: ---------------------------------------------------------------
net session >nul 2>&1
if %errorlevel%==0 goto :admin

echo.
echo  This tool needs administrator privileges to disable the
echo  UserChoice Protection Driver (UCPD).
echo.
echo  Requesting elevation - approve the UAC prompt...
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
if not %errorlevel%==0 (
    echo.
    echo  Elevation was cancelled or failed.
    echo  To run it manually: right-click this file and choose
    echo  "Run as administrator".
    echo.
)
pause
exit /b

:admin
echo.
echo ============================================================
echo   DISABLE UCPD  (UserChoice Protection Driver)
echo ============================================================
echo.
echo  This stops Windows from locking default file-association
echo  choices, so trusted apps can set their own associations.
echo.
echo  Components this will affect:
echo    - UCPD service
echo    - "UCPD velocity" scheduled task
echo    - EnableUCPD policy flag
echo.
set /p confirm=  Proceed? (Y/N): 
if /i not "%confirm%"=="Y" (
    echo.
    echo  Cancelled - no changes were made.
    echo.
    pause
    exit /b 0
)

echo.
echo  [1/3] Disabling UCPD service...
sc config UCPD start= disabled
if errorlevel 1 echo        (service not present on this build - skipped)

echo.
echo  [2/3] Disabling "UCPD velocity" scheduled task...
schtasks /Change /TN "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity" /Disable
if errorlevel 1 echo        (task not present on this build - skipped)

echo.
echo  [3/3] Setting EnableUCPD policy = 0 ...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableUCPD /t REG_DWORD /d 0 /f
if errorlevel 1 echo        (policy write failed - check you are elevated)

echo.
echo ============================================================
echo   Done. A REBOOT is required for this to take effect.
echo ============================================================
echo.
echo  Verify afterwards with:
echo    sc query UCPD
echo    schtasks /Query /TN "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity"
echo.
set /p reboot=  Reboot now? (Y/N): 
if /i "%reboot%"=="Y" (
    echo  Rebooting in 5 seconds...
    shutdown /r /t 5
) else (
    echo  Remember to reboot manually before relying on this.
)

echo.
pause
exit /b 0
