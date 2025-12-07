@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
set B=D:\PROJECT6\Tugas3\backups
set L=%B%\log.txt
set S=%B%\.state
if not exist "%B%" md "%B%"

:M
cls
echo ══════════════════════
echo   BACKUP SCRIPT
echo ══════════════════════
echo 1. Selective
echo 2. Incremental
echo 3. Scheduled
echo 4. Log
echo 5. List
echo 6. Exit
echo ══════════════════════
set /p c=Pilih: 

if %c%==1 goto SEL
if %c%==2 goto INC
if %c%==3 goto SCH
if %c%==4 goto LOG
if %c%==5 goto LIST
if %c%==6 exit
goto M

:SEL
cls
echo Backup folder: data_backup
set P=D:\PROJECT6\Tugas3\data_backup
set T=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set T=!T: =0!
set F=%B%\sel_!T!.zip

echo Proses backup...
cd /d "%P%"
powershell Compress-Archive -Path * -DestinationPath '%F%' -Force

if exist "%F%" (
    for %%A in ("%F%") do set SIZE=%%~zA
    set /a KB=!SIZE!/1024
    echo.
    echo ✓ Backup berhasil!
    echo File: !F!
    echo Size: !KB! KB
    echo %date% %time% Selective !KB!KB >> "%L%"
) else (
    echo ✗ Backup gagal!
)
pause
goto M

:INC
cls
echo Incremental Backup
set P=D:\PROJECT6\Tugas3\data_backup
set T=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set T=!T: =0!
set F=%B%\inc_!T!.zip

if not exist "%S%" (
    echo Full backup pertama kali...
    cd /d "%P%"
    powershell Compress-Archive -Path * -DestinationPath '%F%' -Force
    echo %date% %time% > "%S%"
    echo Full
) else (
    echo Backup file yang berubah...
    cd /d "%P%"
    powershell "$state=Get-Content '%S%';$d=Get-Date $state;Get-ChildItem -Recurse -File|?{$_.LastWriteTime -gt $d}|Compress-Archive -Dest '%F%' -Update"
    echo %date% %time% > "%S%"
    echo Incremental
)

if exist "%F%" (
    for %%A in ("%F%") do set SIZE=%%~zA
    set /a KB=!SIZE!/1024
    echo ✓ Berhasil! Size: !KB! KB
    echo %date% %time% Incremental !KB!KB >> "%L%"
) else (
    echo ✗ Gagal!
)
pause
goto M

:SCH
cls
echo Scheduled Backup
echo 1. Tiap jam
echo 2. Tiap hari 02:00
echo 3. Tiap minggu
set /p s=Pilih: 

set CMD=powershell -Command "Compress-Archive -Path 'D:\PROJECT6\Tugas3\data_backup\*' -DestinationPath 'D:\PROJECT6\Tugas3\backups\auto_$(Get-Date -F yyyyMMdd_HHmmss).zip' -Force"

if %s%==1 schtasks /create /tn BackupAuto /tr "%CMD%" /sc hourly /f >nul
if %s%==2 schtasks /create /tn BackupAuto /tr "%CMD%" /sc daily /st 02:00 /f >nul
if %s%==3 schtasks /create /tn BackupAuto /tr "%CMD%" /sc weekly /d SUN /st 02:00 /f >nul

echo ✓ Jadwal dibuat!
echo Cek: schtasks /query /tn BackupAuto
echo %date% %time% Scheduled >> "%L%"
pause
goto M

:LOG
cls
echo === LOG BACKUP ===
if exist "%L%" (type "%L%") else (echo Kosong)
echo.
pause
goto M

:LIST
cls
echo === LIST BACKUP ===
if exist "%B%\*.zip" (
    dir "%B%\*.zip" /b
    echo.
    for /f "tokens=3" %%s in ('dir "%B%\*.zip" /-c ^| find "File(s)"') do echo Total: %%s bytes
) else (
    echo Kosong
)
echo.
pause
goto M