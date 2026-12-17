@echo off
set "D=%LOCALAPPDATA%\RentLedger"
mkdir "%D%" 2>nul
copy /y "%~dp0RentLedger.html" "%D%" >nul || goto fail
copy /y "%~dp0rent.ico" "%D%" >nul || goto fail
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Rent Ledger.lnk');$s.TargetPath=$env:D+'\RentLedger.html';$s.IconLocation=$env:D+'\rent.ico';$s.Save()" || goto fail
echo Done. Rent Ledger icon is on your Desktop.
pause
exit /b
:fail
echo Setup failed. Extract the zip first, then run this again.
pause
