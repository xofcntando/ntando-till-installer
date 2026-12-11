# Ntando Till - till installer (USB drive)

Copy this whole folder onto a USB drive. Do the steps below on **each till PC** (Windows 10/11).

## What goes on the USB drive
Just this folder:
- `1-INSTALL-TILL.bat` - installs the till (desktop icon + full-screen auto-start)
- `2-PRINTER-STATUS-SETUP.bat` - optional, lets the till see paper out / offline and open the cash drawer
- `UNINSTALL.bat` - removes the shortcuts

The till itself is a website (https://ntills.camdvr.org), so there is no big program to copy. The PC needs **Google Chrome (or Edge)** and **internet for the first start**. After that it keeps selling offline and syncs later.

## Steps per till PC
1. Install Google Chrome if the PC does not have it.
2. Plug in the USB drive, double-click **1-INSTALL-TILL.bat**, press Enter twice (default address, till mode).
3. Set the 80mm receipt printer as the Windows **default printer**.
4. Sign in on the till, click the status chip (top corner), tap **Test print**, and tick **Auto-print**.
5. Optional: run **2-PRINTER-STATUS-SETUP.bat** and follow the on-screen steps, then in the till click the chip -> **Connect printer (USB)**. Skip this and receipts still print, just without paper/offline status.

## Tablets (Android)
No USB drive needed: open the till address in Chrome -> menu -> **Install app**. A USB printer connects straight from the status chip.

## Good to know
- Exit full-screen till mode: **Alt+F4**.
- Change the address: run the installer again and type the new one.
