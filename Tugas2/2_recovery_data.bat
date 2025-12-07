@echo off
setlocal enabledelayedexpansion
color 0A

set "source=D:\PROJECT6\Tugas2\SourceData"
set "dest=D:\PROJECT6\Tugas2\Backup_%date:~-4%%date:~3,2%%date:~0,2%"

mkdir "%source%" 2>nul
mkdir "%dest%" 2>nul

set /a total=0
set /a count=0

echo Scanning files...
for /r "%source%" %%F in (*.pdf *.docx) do set /a total+=1

if %total%==0 (
    echo No PDF/DOCX files found!
    echo Please add files to: %source%
    pause
    exit
)

echo Found %total% files
echo.

for /r "%source%" %%F in (*.pdf *.docx) do (
    set /a count+=1
    set /a prog=count*100/total
    echo [!prog!%%] [!count!/%total%] %%~nxF
    copy "%%F" "%dest%\" >nul
    for %%G in ("%%F") do set sz1=%%~zG
    for %%H in ("%dest%\%%~nxF") do set sz2=%%~zH
    if "!sz1!"=="!sz2!" (echo    OK - !sz1! bytes) else (echo    FAIL)
)

echo.
echo Compressing to ZIP...
powershell Compress-Archive "%dest%\*" "%dest%.zip" -Force

echo.
echo ========================================
echo BACKUP COMPLETED
echo ========================================
echo Files: %count%/%total%
echo Folder: %dest%
echo ZIP: %dest%.zip
echo ========================================
pause