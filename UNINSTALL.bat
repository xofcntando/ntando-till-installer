@echo off
del "%USERPROFILE%\Desktop\Ntando Till.lnk" 2>nul
powershell -NoProfile -Command "Remove-Item ([Environment]::GetFolderPath('Startup')+'\Ntando Till.lnk') -ErrorAction SilentlyContinue; Remove-Item ([Environment]::GetFolderPath('Desktop')+'\Ntando Till.lnk') -ErrorAction SilentlyContinue"
echo Removed Ntando Till shortcuts.
pause
