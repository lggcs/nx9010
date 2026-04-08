# Compaq nx9010 — Default Drivers & Software Recovery Disk

This is the factory recovery and driver/software disk for the **HP/Compaq nx9010** notebook computer (circa 2002–2003). The nx9010 was a mainstream business laptop built on the **ATI RS200M (Mobility Radeon IGP 320M)** chipset with an ALi southbridge, manufactured by Quanta Computer as ODM. It shipped with **Windows XP** (Home or Professional).

This disk contains the full suite of OEM drivers, bundled applications, Compaq system management components, and a bonus scanner driver package.

---

## Hardware Profile

| Component | Device |
|---|---|
| **System Chipset** | ATI U1 (ALi-based) AGP Bridge |
| **Graphics** | ATI RS200M Mobility Radeon IGP 320M |
| **Audio** | Conexant AC97 (ALi-based) |
| **Modem** | Conexant HSF 56K ACLink (ALi PLUS) |
| **Ethernet** | National Semiconductor DP83815 10/100 MacPhyter |
| **WiFi Option A** | Broadcom BCM430G 802.11g (HP WLAN 54g W450) |
| **WiFi Option B** | LAN-Express 802.11b (Intersil Prism HFA384X) |
| **Infrared** | ALi Fast IR (FIR) Controller |
| **Touchpad** | Synaptics PS/2 TouchPad (with hardware scroll) |
| **Hotkeys** | Quanta/Dritek One-Touch keyboard filter |
| **Optical Drive** | Internal DVD/CD-RW combo |

---

## Directory Structure

```
nx9010/
├── cpqs/            Compaq system management framework
│   ├── quicksr/     Quick Start Recovery module
│   └── scom/        Service Connection Manager component library
├── Downloads/
│   └── SWSetup/     HP Software Setup — master driver & app installer
├── Drivers/
│   └── SonyUSB/     Sony HandyCam USB streaming driver
└── scanv237/        IBM IdeaScan flatbed scanner driver & software
```

---

## `cpqs/` — Compaq System Management Framework

Pre-installed Compaq support infrastructure. These are COM/WMI runtime libraries called by higher-level tools like Compaq Knowledge Center and FixMyPresario.

### `cpqs/quicksr/` — Quick Start Recovery

Compaq's factory restore UI module. Contains a single DLL (`UIADLL.dll`) that provides the user interface shell for the Quick Restore preload/recovery process.

### `cpqs/scom/` — Service Connection Manager

The SCOM framework is a WMI/COM-based system for hardware enumeration, driver management, diagnostics, and support integration. Components:

| File | Purpose |
|---|---|
| `scom.dll` | Core SCOM COM provider — WMI classes `Cpq_Scom`, `Cpq_Profiler` in `\Root\Compaq` namespace |
| `scdrivers.dll` | CPQ Driver Enumerator — lists active drivers by class via registry |
| `scdmi.dll` | DMI/SMBIOS data provider — exposes hardware inventory data |
| `scos.dll` | Operating System enumeration — identifies installed Windows version |
| `scpartnumber.dll` | Software/part number tracking — maps Compaq part numbers to installed software |
| `CpqCva.dll` | CVA file parser — reads Compaq SoftPaq descriptor/manifest files |
| `cpqstartmenu.dll` | Start Menu manager for FixMyPresario — manages startup items |
| `customerreginfo.dll` | Customer Registration provider — out-of-box experience / product registration |
| `edid.dll` | EDID reader — detects connected monitor via DDC/CI |
| `memusage.dll` | Memory usage reporter — enumerates running programs and RAM consumption |
| `modemcheck.dll` | Modem diagnostics — checks PCTel modem hardware and connection quality |
| `modemutil.dll` | Modem utility — RAS dial-up connectivity and modem enumeration |
| `migrate.dll` | OS Migration helper — assists upgrading Win9x → Win2K/XP |
| `srmclean.exe` | System Recovery Manager cleanup tool (FixMyPresario component) |
| `Help.ico` | Help icon resource |

---

## `Downloads/SWSetup/` — HP Software Setup (Master Installer)

The main recovery payload. Contains all factory drivers and bundled applications, managed by the HP Application Installer (`AppInstl/COMP.INI` manifests 16 installable items). Each subfolder is a self-contained installer.

### Applications

| Directory | Software | Details |
|---|---|---|
| `Adobe/` | **Adobe Acrobat Reader 5.1** | PDF viewer, OEM silent-install mode |
| `DVD/` | **InterVideo WinDVD Player** | DVD playback software, 27 languages |
| `Norton/` | **Symantec Norton AntiVirus 2002** | v8.0.0.58 with virus definitions and LiveUpdate |
| `Quicken/` | **Quicken 2003 New User Edition** | Intuit personal finance (does not import from prior versions) |
| `Roxio/` | **Easy CD Creator 5** | CD/DVD burning, MSI-based installer with 13 languages |
| `MusicMch/` | **MUSICMATCH Jukebox** | HP Notebook Utilities SKU, requires IE 5+ and WMP 7+ |

### Drivers

| Directory | Device | Key Files |
|---|---|---|
| `Video/` | **ATI RS200M XP Video Driver** | `CX_06126.INF` — Mobility Radeon IGP 320M display driver |
| `ATICP/` | **ATI Control Panel Utility** | Registry-based config for ATI graphics, 24 languages |
| `Audio/` | **Conexant AC97 Audio Driver** | `hpa0850.inf` — WDM driver for AC97 audio |
| `Modem/` | **Conexant 56K ACLink Modem** | `hpm08505.inf` — HSF modem driver v5.03.09, data/fax/voice |
| `Network/` | **NatSemi DP83815 10/100 Ethernet** | `NET83815.INF` — MacPhyter miniport driver v5.0.135.21 |
| `Misc1/` | **ATI U1 AGP Driver** | `GARTNT.INF` — AGP filter/miniport driver v5.0.2195.1003 |
| `Misc4/` | **HP WLAN 54g + ALi Fast IR** | `bcmwl5.inf` (Broadcom 802.11g) + `IRALI.INF` (ALi FIR v1.26) |
| `Misc5/` | **LAN-Express 802.11b WiFi** | `NetWlan.INF` — Intersil Prism-based wireless v1.07.29 |
| `Touchpad/` | **Synaptics Touchpad Driver** | `SynTP.inf` v7.4.2.0 with hardware scroll, 16 languages |
| `OneTouch/` | **HP One-Touch Buttons** | `ONETOUCH.INF` v1.6.8 — Quanta/Dritek keyboard filter driver |

### Utilities

| Directory | Software | Details |
|---|---|---|
| `NBUTIL/` | **Notebook Utilities** | HP-specific power management, hotkeys, and notebook tools |
| `Default/` | **System Default Settings** | Restores factory Windows preferences |

### Other

| Directory | Contents |
|---|---|
| `Sw_ver/` | 47 `.cva` version descriptor files — HP Compaq Version Archive catalog for every component |
| `AppInstl/` | HP Application Installer engine and master manifest (`COMP.INI`) |
| `DESKJET/` | HP Deskjet printer software (self-extracting executable) |
| `PHOTO/` | HP Photo software (self-extracting executable) |
| `HSC/` | Compaq Health/Security component (`CHSInstall.exe`) |

---

## `Drivers/SonyUSB/` — Sony HandyCam USB Streaming Driver

**Version:** 1.0.0.54 (September 13, 2002) | **WHQL Certified**

Enables a Sony HandyCam digital camcorder (USB VID `054C` / PID `0045`) to function as a USB video and audio capture device on Windows 2000/XP. The composite device exposes two interfaces:

- **Video capture** — DirectShow video capture source ("Sony Digital Imaging Video") with custom YUY2 codec
- **Audio capture** — Standard USB Audio class ("Sony Digital Imaging Audio")

| File | Purpose |
|---|---|
| `sonyhcusb2k.inf` | USB composite device installer |
| `sonyhc2kdisk.inf` | Video streaming driver installer |
| `sonyhcaudio2k.inf` | Audio capture driver installer |
| `sonyhc.cat` | WHQL-signed catalog |
| `sonyhcb.sys` | Base kernel driver (boot-start) |
| `sonyhcs.sys` | Stream class kernel driver (demand-start) |
| `sonyhcc.sys` | Auxiliary kernel component |
| `SONYHCY.DLL` | YUY2 video codec filter ("SONY HandyCam YUY2 Filter v1.0") |
| `Sonyhcp.dll` | 40×30 px device property page bitmap |

---

## `scanv237/` — IBM IdeaScan Color Flatbed Scanner

**Model:** IBM MT 0275-011 | **Software Version:** 2.37 (May 1999)

InstallShield 5.x setup for the IBM IdeaScan parallel-port color flatbed scanner (36-bit color, 24-bit output). Connects via SPP/EPP parallel port with printer pass-through. Targets Windows 3.1, 95, and NT 3.51/4.0.

### Bundled Software

| Software | Purpose |
|---|---|
| **ArcSoft PhotoBase 1.2** | Image management and organizer |
| **ArcSoft PhotoStudio 2.0 SE** | Image editing |
| **ArcSoft PhotoFantasy 1.0** | Fun photo effects |
| **ArcSoft PhotoPrinter 1.0** | Photo printing utility |
| **TextBridge Classic 2.0** | OCR by ScanSoft/Xerox |

### Driver Components

- `FASTPARA.SYS` — Windows NT kernel-mode parallel port driver
- `FASTPARA.VXD` — Windows 95/98 virtual device driver
- TWAIN driver — installed to `\Twain_32\IBMScanner\`

### Setup Options

- **Typical** — Full installation (~20 MB)
- **Compact** — Minimal installation (~10 MB)
- **Custom** — User-selectable components

Supports 8 setup languages with localized dialogs in 30+ locales.

---

## Historical Context

The Compaq nx9010 was released shortly after the HP-Compaq merger (2002). As a result, this disk contains a mix of both **Compaq-branded** utilities (SCOM framework, FixMyPresario references) and **HP-branded** installers (HP Application Installer, HP WLAN, HP One-Touch). The system's OEM PCI subsystem IDs use vendor `103C` (HP), and the ODM manufacturer was Quanta Computer.

All software dates from approximately **late 2002 to early 2003**, firmly targeting **Windows XP** as the primary OS with some components also supporting Windows 2000.