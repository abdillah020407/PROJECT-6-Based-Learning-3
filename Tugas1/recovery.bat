@echo off
echo === RECOVERY ===
echo [%time%] Recovery Start >> log.txt
if not exist C:\Recovery\data.txt echo File HILANG!
copy C:\Recovery\backup.txt C:\Recovery\data.txt >nul
if exist C:\Recovery\data.txt echo File BERHASIL di-recovery!
echo [%time%] Recovery Done >> log.txt
notepad log.txt
pause
