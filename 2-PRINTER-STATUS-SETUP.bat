@echo off
title Ntando Till - Printer status setup (optional)
echo This lets the till see paper out / cover open / offline and open the cash drawer.
echo It switches the printer's USB driver to WinUSB with the free Zadig tool.
echo AFTER this, the printer works ONLY through Ntando Till (not Word, etc).
echo To undo: Device Manager - printer - Update driver - Search automatically.
echo.
echo Plug in the receipt printer, switch it on, then press any key.
pause >nul
if not exist "%TEMP%\zadig.exe" powershell -NoProfile -Command "Invoke-WebRequest 'https://github.com/pbatard/libwdi/releases/download/v1.5.1/zadig-2.9.exe' -OutFile '%TEMP%\zadig.exe'"
echo.
echo In Zadig:  Options - List All Devices  -> pick your printer (USB Printing Support)
echo            driver box on the right = WinUSB  -> click Replace Driver (or Install).
start "" "%TEMP%\zadig.exe"
echo.
echo When Zadig says it succeeded, open Ntando Till, click the status chip, then "Connect printer (USB)".
pause
