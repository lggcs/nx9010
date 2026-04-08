 ALi Fast Infrared Controller Driver V1.141 for Windows 98 SE, Windows ME and Windows 2000

 =========================================================================================

 ------------
 INTRODUCTION
 ------------

  This driver supports ALi Fast Infrared Controller under Windows 98 SE,
  Windows ME and Windows 2000

 -------------------------
 CONTENTS OF THIS DOCUMENT
 -------------------------

  1. Installation Instructions
  2. Uninstallation Instructions
  3. Change List
  4. Trouble Shooting

 ----------------------------
 1. Installation Instructions
 ----------------------------

  (Windows 98 SE & Windows ME)
 
  1. Install ALi FIR Driver
     - Run the setup program.
     - This program will copy driver files into your Windows system, then restart your computer.
  2. After system reboot, Windows will find the new hardware "ALi Fast Infrared Controller" and
     install the driver.
  3. Restart the computer again to complete the installation.
  
  (Windows 2000)	

  1. Install ALi FIR Driver
     - Run the setup program.
     - This program will install and load the driver and you don't have to reboot the computer.

 ------------------------------
 2. Uninstallation Instructions
 ------------------------------

  1. Open "Control Panel" folder.
  2. Invoke "Add\Remove Programs" icon.
  3. Choose "ALi FIR Driver" item.
  4. Click on "Add/Remove" button to remove drivers.

 ------------------------------
 3. Change List
 ------------------------------

  V1.141

     1. Support NDIS5.0
     2. PC99 WHQL logo certified
     3. Use hardware CRC checking 

  V1.14

     1. Update driver to support NDIS5.0.
     2  PC99 WHQL logo certified	
     3. Resolve the problem that the setup program can't work in ACPI mode in version 1.13

 ------------------------------
 4. Trouble Shooting
 ------------------------------  
  1. In Windows 98, the Microsoft default IrDA Driver "Infrared PnP Serial Port (*PNP0510)"
     can't work when the BIOS setting is changed from IrDA to FIR or FIR to IrDA    
     ===> There are two ways to solve this probelm.
     (1) Before you change the BIOS settings, please remove the device from device manager
         first, then reboot the system to change the BIOS setting. When the Windows 98
         starts, it will find the new device and will reinstall the default driver again.
     (2) Install ALi supported FIR driver when you choose the FIR BIOS setting. Then you
         won't have probelm anymore.