REM DESCRIPTION
REM Creates an exFAT empty ramdrive of size N megabytes (hack the script to change the size) in memory, using ImDisk (Windows). Must be run as Administrator to format the new drive in the same step as creation.

REM DEPENDENCIES
REM imdisk must be installed and in your PATH.

REM USAGE
REM Copy this elsewhere and customize it per your wants to create a ramdrive automatically at system start (for example with task scheduler). Or, hack and double-click the script. Or, run it from cmd:
REM    Ramdrive_make_nMB_exFAT.cmd
REM If you run it from cmd you may pass a parameter %1, which is the size of the ramdrive in megabytes (where 1000 megabytes would be approximately a gigabyte). For example to create a 1,500 megabyte ramdrive, run:
REM    Ramdrive_make_nMB_exFAT.cmd 1500

REM NOTES
REM - The ramdrive is formatted as exFAT because that's a permissionless filesystem, which does away with permissions metadata overhead. Permissions will be created for files if they are copied out of the ramdrive to a typical permissioned file system like NTFS.
REM - If you specify a size for the drive that exceeds the exFAT partition maximum size, automatic formatting of the ramdrive may fail, and you may need to manually format it.
REM - Change the number in the DEFAULT_RAMDRIVE_SIZE variable assignment to change the drive size in megabytes (where 1,000 ~= 1 gigabyte, or 400 is ~400 megabytes).

@ECHO OFF

SET "DEFAULT_RAMDRIVE_SIZE=1240"
if "%~1"=="" (
    set "RAMDRIVE_SIZE_IN_MILLION_BYTES=%DEFAULT_RAMDRIVE_SIZE%"
    echo Ramdrive set to default size %DEFAULT_RAMDRIVE_SIZE% MB.
) else (
    set "RAMDRIVE_SIZE_IN_MILLION_BYTES=%~1"
    echo Ramdrive set via argument to size %~1 MB.
)

REM Check for administrator privileges
%SystemRoot%\System32\net.exe session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ! ==
    echo ERROR: This script must be run as Administrator.
    echo Please right-click on the script or Command Prompt and select "Run as administrator".
    echo.
    pause
    exit /b 1
)

REM Check if R: drive already exists
if exist R:\ (
    echo.
    echo ERROR: Drive R: already exists!
    echo.
    pause
    exit /b 1
)

REM Create virtual hard disk in memory
echo Creating virtual disk R:...
imdisk -a -t vm -s %RAMDRIVE_SIZE_IN_MILLION_BYTES%M -m R: -o hd
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to create ImDisk virtual drive R:.
    echo.
    pause
    exit /b 1
)

REM Wait 1 second for Windows to register the drive letter
%SystemRoot%\System32\timeout.exe /t 1 /nobreak >nul

REM Format the newly created drive as exFAT
echo Formatting R: as exFAT...
call %SystemRoot%\System32\format.com R: /FS:exFAT /V:RAMDRIVE /Q /Y
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Drive R: was created, but exFAT formatting failed.
    echo.
    pause
    exit /b 1
)

echo.
echo SUCCESS: Formatted exFAT ramdrive R: (%RAMDRIVE_SIZE_IN_MILLION_BYTES% MB) created!
echo.
pause
