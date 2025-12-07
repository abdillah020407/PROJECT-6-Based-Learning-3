@echo off
echo === SETUP RECOVERY ===
echo[%time%] Setup Start > log.txt
mkdir C:\Recovery 2>nul
echo Data Test > C:\Recovery\data.txt
echo Backup Data > C:\Recovery\backup.txt
del C:\Recovery\data.txt
echo [%time%] Setup Done >> log.txt
echo Setup Selesai! File data.txt dihapus
pause