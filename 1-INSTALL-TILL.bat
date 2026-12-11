@echo off
setlocal
title Ntando Till - Install
set "URL=https://ntills.camdvr.org"
set /p URL=Till web address [%URL%]: 
if "%URL%"=="" set "URL=https://ntills.camdvr.org"
echo.
echo   1 = Till mode (full screen, starts automatically, receipts print silently)  [recommended]
echo   2 = Normal window (desktop icon only)
set "MODE=1"
set /p MODE=Choose 1 or 2 [1]: 
set "BROWSER="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do (
  if exist %%P if not defined BROWSER set "BROWSER=%%~P"
)
if not defined BROWSER (
  echo Chrome or Edge was not found. Install Google Chrome first: https://www.google.com/chrome
  pause & exit /b 1
)
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -Command"
%PS% "$w=New-Object -COM WScript.Shell; $s=$w.CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Ntando Till.lnk'); $s.TargetPath='%BROWSER%'; $s.Arguments='--app=%URL% --kiosk-printing --start-maximized'; $s.Save()"
if "%MODE%"=="2" goto done
%PS% "$w=New-Object -COM WScript.Shell; $s=$w.CreateShortcut([Environment]::GetFolderPath('Startup')+'\Ntando Till.lnk'); $s.TargetPath='%BROWSER%'; $s.Arguments='--kiosk --kiosk-printing --app=%URL%'; $s.Save()"
:done
echo.
echo Done. Desktop icon "Ntando Till" created.
if not "%MODE%"=="2" echo Till mode: it opens full screen every time this PC starts. Press Alt+F4 to exit.
echo.
echo NEXT: set the receipt printer as the Windows DEFAULT printer.
echo Then open Ntando Till, click the status chip (top corner) to test print.
start "" "%BROWSER%" --app=%URL% --kiosk-printing
pause
