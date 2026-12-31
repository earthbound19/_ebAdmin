:: ============================================================
:: DESCRIPTION
::   Re-enables the Windows UserChoice Protection Driver (UCPD),
::   if it was disabled by:
::
::     UCPD_disable_microsoft_gatekeeping_file_type_open_with.bat
::   -- or similar: restoring its protection against
::   file-association hijacking and returning default-app
::   control to Windows.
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
::        Expected: STATE: 4 RUNNING, START_TYPE: 2 AUTO_START
::
::     2) schtasks /Query /TN "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity"
::        Expected: "Enabled"
::        (some builds have no such task - a "not found" error is OK)
::
::     3) reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableUCPD
::        Expected: ERROR - "unable to find"
::        (the override value is gone; no value = UCPD on by default)
::
::     4) driverquery | findstr /i UCPD
::        Expected: UCPD.sys listed  (driver loaded and enforcing)
:: ============================================================
:: CODE
@echo off
setlocal

title Enable UCPD - UserChoice Protection Driver

:: ---------------------------------------------------------------
:: Admin check: "net session" only succeeds with elevated rights.
:: ---------------------------------------------------------------
net session >nul 2>&1
if %errorlevel%==0 goto :admin

echo.
echo  This tool needs administrator privileges to re-enable the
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
echo   ENABLE UCPD  (UserChoice Protection Driver)
echo ============================================================
echo.
echo  This restores Windows' protection against file-association
echo  hijacking.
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
echo  [1/3] Enabling UCPD service...
sc config UCPD start= auto
if errorlevel 1 echo        (service not present on this build - skipped)

echo.
echo  [2/3] Enabling "UCPD velocity" scheduled task...
schtasks /Change /TN "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity" /Enable
if errorlevel 1 echo        (task not present on this build - skipped)

echo.
echo  [3/3] Removing EnableUCPD policy override...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableUCPD /f >nul 2>&1
if errorlevel 1 echo        (no EnableUCPD override present - nothing to remove)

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
    echo  Remember to reboot manually to fully re-enable protection.
)

echo.
pause
exit /b 0
