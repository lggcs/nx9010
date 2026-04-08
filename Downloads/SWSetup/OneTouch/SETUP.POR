[Setup System]
AP Name = One-Touch Setup Program
Show Setup Completed Message = 1
DLL File Name for Remove Previous Version = DelPrevV.DLL
DLL File Name for Add Device = SetupDev.DLL
DLL File Name for Check Administrator = SetupDev.DLL
DLL File Name for Install Catalog File = InstCat.DLL

[Background]
Small Font = 1
Product Company =
Product Name = Um-Toque 

[Initiation]
ReBoot System = 1
Replace Path = 1
Title Name = One-Touch
Install Name = One-Touch buttons
DefDir = <ProgramFilesDir>\HPQ\One-Touch
Copy File From SubDir = 1
SubDir 1 = OSDRC
SpeDir 1 = <Windows>\System32\Drivers
;Group 1 = One-Touch
Group 1 = Utilities\One-Touch
Write INI 1 = <DefDir>\UnInst32.INI
Write INI 2 = <Windows>\QT4HPOT.UNI

[Replace File]
File 1 = UNINST32.EXE
File 2 = CDROMUTL.DLL
File 3 = COMFNUTL.DLL
File 4 = LGKCUTL.DLL
File 5 = MIXERUTL.DLL
File 6 = OSDUTL.DLL
File 7 = OTBTNCPL.DLL
File 8 = OTOSDCPL.DLL
File 9 = RGNMAKER.DLL
File 10 = SZUPFUTL.DLL
File 11 = ONETOUCH.EXE
File 12 = OTBTNCPL.HLP
File 13 = OTOSDCPL.HLP
File 14 = ONETOUCH.CFG
File 15 = README.TXT
File 16 = DKbFltr.SYS
File 17 = RMDEVICE.EXE
File 18 = WND2FILE.DLL
File 19 = VERSION.IDT

[Windows]
File 1.1 = UNINST32.EXE

[DefDir]
File 1.1 = CDROMUTL.DLL
File 1.2 = COMFNUTL.DLL
File 1.3 = LGKCUTL.DLL
File 1.4 = MIXERUTL.DLL
File 1.5 = OSDUTL.DLL
File 1.6 = OTBTNCPL.DLL
File 1.7 = OTOSDCPL.DLL
File 1.8 = RGNMAKER.DLL
File 1.9 = SZUPFUTL.DLL
File 1.10 = ONETOUCH.EXE
File 1.11 = ONETOUCH.CFG
File 1.12 = OTBTNCPL.HLP,	OTBTNCPL.POR
File 1.13 = OTOSDCPL.HLP,	OTOSDCPL.POR
File 1.14 = README.TXT,		README.POR
File 1.15 = RMDEVICE.EXE

File 1.16 = OTBTNS.BMP
File 1.17 = OTLAYOUT.BMP

File 1.18 = WND2FILE.DLL
File 1.19 = VERSION.IDT

[SubDir 1]
File 1.1 = NEXT.BMP
File 1.2 = STOP.BMP
File 1.3 = PLAYPAUS.BMP
File 1.4 = PREVIOUS.BMP

[SpeDir 1]
File 1.1 = DKbFltr.SYS

[Group 1]
Item 1 = <DefDir>\OneTouch.EXE /KbProperty, One-Touch Configuration
;Item 2 = <Windows>\UnInst32.exe QT4HPOT.UNI, UnInstall

[Write INI 1]
Item 1 = System, Product Name, One-Touch
Item 2 = System, Reboot System, 1
Item 3 = System, Check Administrator, 1
;Item 4 = Group, Group 1, One-Touch
Item 4 = Group By Shortcut, Group 1, Utilities\One-Touch
Item 5 = UnRegister, Key 1, HKEY_LOCAL_MACHINE
Item 6 = UnRegister, SubKey 1, SOFTWARE\Microsoft\Windows\CurrentVersion\Run
Item 7 = UnRegister, Key Class 1, NULL
Item 8 = UnRegister, Name 1.1, QT4HPOT
Item 9 = UnRegisterTree, Key 1, HKEY_CLASSES_ROOT
Item 10 = UnRegisterTree, SubKey 1, CLSID\{313B6020-FE84-11d4-B05A-004005664FBF}
Item 11 = UnRegisterTree, Key 2, HKEY_LOCAL_MACHINE
Item 12 = UnRegisterTree, SubKey 2, SOFTWARE\Microsoft\Windows\CurrentVersion\Controls Folder\Keyboard\shellex\PropertySheetHandlers\One-Touch
Item 13 = UnRegisterTree, Key 3, HKEY_CLASSES_ROOT
Item 14 = UnRegisterTree, SubKey 3, CLSID\{313B6021-FE84-11d4-B05A-004005664FBF}
Item 15 = UnRegisterTree, Key 4, HKEY_LOCAL_MACHINE
Item 16 = UnRegisterTree, SubKey 4, SOFTWARE\Microsoft\Windows\CurrentVersion\Controls Folder\Keyboard\shellex\PropertySheetHandlers\One-Touch OSD
Item 17 = UnRegisterTree, Key 5, HKEY_LOCAL_MACHINE
Item 18 = UnRegisterTree, SubKey 5, Software\Hewlett-Packard\One-Touch
Item 19 = UnRegisterTree, Key 6, HKEY_CURRENT_USER
Item 20 = UnRegisterTree, SubKey 6, Software\Hewlett-Packard\One-Touch
Item 21 = UnRegisterDevice, Class Name, Keyboard
Item 22 = UnRegisterDevice, Device Name, One-Touch Buttons
Item 23 = UnRegisterDevice, Filter Name, DKbFltr
Item 24 = Execute File, File 1, OneTouch.EXE /uninstall
Item 25 = Delete File, File 1, QT4HPOT.UNI :@
Item 26 = Delete File, File 2, System32\Drivers\DKbFltr.SYS :@
Item 27 = Uninstall, Key, HKEY_LOCAL_MACHINE
Item 28 = Uninstall, SubKey, QT4HPOT
Item 29 = RemoveDevice Execute File, File, RmDevice.EXE Keyboard "One-Touch Buttons"

[Write INI 2]
Install Path = System, Path
Item 1 = System, UnInstall Info File, UnInst32.INI

[Register]
Key 1 = HKEY_LOCAL_MACHINE
SubKey 1 = SOFTWARE\Microsoft\Windows\CurrentVersion\Run
Name 1.1 = QT4HPOT
Data 1.1 = <DefDir>\OneTouch.EXE

Key 2 = HKEY_CLASSES_ROOT
SubKey 2 = CLSID\{313B6020-FE84-11d4-B05A-004005664FBF}\InProcServer32
Name 2.1 = NULL
Data 2.1 = <DefDir>\OTBTNCPL.DLL
Name 2.2 = ThreadingModel
Data 2.2 = Apartment

Key 3 = HKEY_LOCAL_MACHINE
SubKey 3 = SOFTWARE\Microsoft\Windows\CurrentVersion\Controls Folder\Keyboard\shellex\PropertySheetHandlers\One-Touch
Name 3.1 = NULL
Data 3.1 = {313B6020-FE84-11d4-B05A-004005664FBF}

Key 4 = HKEY_CLASSES_ROOT
SubKey 4 = CLSID\{313B6021-FE84-11d4-B05A-004005664FBF}\InProcServer32
Name 4.1 = NULL
Data 4.1 = <DefDir>\OTOSDCPL.DLL
Name 4.2 = ThreadingModel
Data 4.2 = Apartment

Key 5 = HKEY_LOCAL_MACHINE
SubKey 5 = SOFTWARE\Microsoft\Windows\CurrentVersion\Controls Folder\Keyboard\shellex\PropertySheetHandlers\One-Touch OSD
Name 5.1 = NULL
Data 5.1 = {313B6021-FE84-11d4-B05A-004005664FBF}

; OSDUtl.DLL
Key 6 = HKEY_LOCAL_MACHINE
SubKey 6 = Software\Hewlett-Packard\One-Touch\Onscreen
Name 6.1 = Color
Data 6.1 = 00FF00
Name 6.2 = Position
Data 6.2 = 9
Name 6.3 = Display Seconds
Data 6.3 = 1
Name 6.4 = Normal String Length
Data 6.4 = 18
Name 6.5 = RC Path
Data 6.5 = OSDRC
Name 6.6 = Transparent
Data 6.6 = 1
Name 6.7 = OneTouchOSD
Data 6.7 = 1
Name 6.8 = VolumeOSD
Data 6.8 = 1
Name 6.9 = MultiMediaOSD
Data 6.9 = 0
Name 6.10 = Default_OneTouchOSD
Data 6.10 = 1
Name 6.11 = Default_VolumeOSD
Data 6.11 = 0
Name 6.12 = Default_MultiMediaOSD
Data 6.12 = 1
Name 6.13 = Show System Wake-up CheckBox
Data 6.13 = 0

Key 7 = HKEY_LOCAL_MACHINE
SubKey 7 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Play/Pause
Name 7.1 = ID
Data 7.1 = 102
Name 7.2 = Text
Data 7.2 = Play/Pausar 
Name 7.3 = Bitmap
Data 7.3 = PlayPaus.BMP

Key 8 = HKEY_LOCAL_MACHINE
SubKey 8 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Previous Track
Name 8.1 = ID
Data 8.1 = 106
Name 8.2 = Text
Data 8.2 = Faixa Anterior 
Name 8.3 = Bitmap
Data 8.3 = Previous.BMP

Key 9 = HKEY_LOCAL_MACHINE
SubKey 9 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Next Track
Name 9.1 = ID
Data 9.1 = 107
Name 9.2 = Text
Data 9.2 = Próxima Faixa 
Name 9.3 = Bitmap
Data 9.3 = Next.BMP

Key 10 = HKEY_LOCAL_MACHINE
SubKey 10 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Stop
Name 10.1 = ID
Data 10.1 = 103
Name 10.2 = Text
Data 10.2 = Parar 
Name 10.3 = Bitmap
Data 10.3 = Stop.BMP

Key 11 = HKEY_LOCAL_MACHINE
SubKey 11 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Mute
Name 11.1 = ID
Data 11.1 = 1
Name 11.2 = Text
Data 11.2 = Tornar Mudo 
Name 11.3 = Position
Data 11.3 = 7

Key 12 = HKEY_LOCAL_MACHINE
SubKey 12 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\UnMute
Name 12.1 = ID
Data 12.1 = 2
Name 12.2 = Text
Data 12.2 = Mudo Desligado 
Name 12.3 = Position
Data 12.3 = 7

Key 13 = HKEY_LOCAL_MACHINE
SubKey 13 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Volume
Name 13.1 = Volume ID
Data 13.1 = 3
Name 13.2 = Text
Data 13.2 = Volume 
Name 13.3 = Max Volume Bar Level
Data 13.3 = 10

Key 14 = HKEY_LOCAL_MACHINE
SubKey 14 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\NO CD
Name 14.1 = ID
Data 14.1 = 300
Name 14.2 = Text
Data 14.2 = SEM CD 

Key 15 = HKEY_LOCAL_MACHINE
SubKey 15 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Video CD
Name 15.1 = ID
Data 15.1 = 304
Name 15.2 = Text
Data 15.2 = CD de Vídeo 

Key 16 = HKEY_LOCAL_MACHINE
SubKey 16 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Audio CD
Name 16.1 = ID
Data 16.1 = 302
Name 16.2 = Text
Data 16.2 = CD de Áudio 

Key 17 = HKEY_LOCAL_MACHINE
SubKey 17 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\DVD
Name 17.1 = ID
Data 17.1 = 306
Name 17.2 = Text
Data 17.2 = DVD

Key 18 = HKEY_LOCAL_MACHINE
SubKey 18 = Software\Hewlett-Packard\One-Touch\Onscreen\Predefined\Data CD
Name 18.1 = ID
Data 18.1 = 301
Name 18.2 = Text
Data 18.2 = CD de Dados 

Key 19 = HKEY_LOCAL_MACHINE
SubKey 19 = Software\Hewlett-Packard\One-Touch
Name 19.1 = ButtonsPicture
Data 19.1 = OTLAYOUT.BMP
Name 19.2 = Quick Lock Command
Data 19.2 = quiklock

Key 20 = HKEY_LOCAL_MACHINE
SubKey 20 = Software\Hewlett-Packard\One-Touch\Button1
Name 20.1 = Default_Label
Data 20.1 = Correspondência 
Name 20.2 = Default_Command
Data 20.2 = Msimn.exe
Name 20.3 = Default_CommandType
Data 20.3 = 3
Name 20.4 = Default_Parameter
Data 20.4 =
Name 20.5 = Default_Action
Data 20.5 =
Name 20.6 = Default_FirstUse
Data 20.6 = 1
Name 20.7 = ScanCode
Data 20.7 = 0x6C
Name 20.8 = SpecialActionKey
Data 20.8 = 1
Name 20.9 = SpecialActionText
Data 20.9 = Correspondência 
Name 20.10 = IconFile
Data 20.10 = OTBTNS.BMP
Name 20.11 = IconOffset
Data 20.11 = 2
Name 20.12 = System Wake-up
Data 20.12 = On
Name 20.13 = System Wake-up for UnInstall
Data 20.13 = Off
Name 20.14 = Default_NoExecuteAfterWake
Data 20.14 = 0
Name 20.15 = Default_NoOnScreenMessage
Data 20.15 = 0

Key 21 = HKEY_LOCAL_MACHINE
SubKey 21 = Software\Hewlett-Packard\One-Touch\Button2
Name 21.1 = Default_Label
Data 21.1 = Buscar 
Name 21.2 = Default_Command
Data 21.2 = www.yahoo.com
Name 21.3 = Default_CommandType
Data 21.3 = 3
Name 21.4 = Default_Parameter
Data 21.4 = 
Name 21.5 = Default_Action
Data 21.5 =
Name 21.6 = Default_FirstUse
Data 21.6 = 1
Name 21.7 = ScanCode
Data 21.7 = 0x74
Name 21.8 = SpecialActionKey
Data 21.8 = 1
Name 21.9 = SpecialActionText
Data 21.9 = Buscar 
Name 21.10 = IconFile
Data 21.10 = OTBTNS.BMP
Name 21.11 = IconOffset
Data 21.11 = 1
Name 21.12 = System Wake-up
Data 21.12 = On
Name 21.13 = System Wake-up for UnInstall
Data 21.13 = Off
Name 21.14 = Default_NoExecuteAfterWake
Data 21.14 = 0
Name 21.15 = Default_NoOnScreenMessage
Data 21.15 = 0

Key 22 = HKEY_LOCAL_MACHINE
SubKey 22 = Software\Hewlett-Packard\One-Touch\Button3
Name 22.1 = Default_Label
Data 22.1 = Internet 
Name 22.2 = Default_Command
Data 22.2 = IExplore.EXE
Name 22.3 = Default_CommandType
Data 22.3 = 3
Name 22.4 = Default_Parameter
Data 22.4 =
Name 22.5 = Default_Action
Data 22.5 =
Name 22.6 = Default_FirstUse
Data 22.6 = 1
Name 22.7 = ScanCode
Data 22.7 = 0x32
Name 22.8 = SpecialActionKey
Data 22.8 = 1
Name 22.9 = SpecialActionText
Data 22.9 = Web Home Page
Name 22.10 = IconFile
Data 22.10 = OTBTNS.BMP
Name 22.11 = IconOffset
Data 22.11 = 4
Name 22.12 = System Wake-up
Data 22.12 = On
Name 22.13 = System Wake-up for UnInstall
Data 22.13 = Off
Name 22.14 = Default_NoExecuteAfterWake
Data 22.14 = 0
Name 22.15 = Default_NoOnScreenMessage
Data 22.15 = 0

Key 23 = HKEY_LOCAL_MACHINE
SubKey 23 = Software\Hewlett-Packard\One-Touch\Button4
Name 23.1 = Default_Label
Data 23.1 = Trava Rápida 
Name 23.2 = Default_Command
Data 23.2 = CSIDL_PROGRAM_FILES\HPQ\Notebook Utilities\quiklock.exe
Name 23.3 = Default_CommandType
Data 23.3 = 0
Name 23.4 = Default_Parameter
Data 23.4 = 
Name 23.5 = Default_Action
Data 23.5 =
Name 23.6 = Default_FirstUse
Data 23.6 = 1
Name 23.7 = ScanCode
Data 23.7 = 0x73
Name 23.8 = SpecialActionKey
Data 23.8 = 0
Name 23.9 = SpecialActionText
Data 23.9 =
Name 23.10 = IconFile
Data 23.10 = OTBTNS.BMP
Name 23.11 = IconOffset
Data 23.11 = 3
Name 23.12 = System Wake-up
Data 23.12 = On
Name 23.13 = System Wake-up for UnInstall
Data 23.13 = Off
Name 23.14 = Default_NoExecuteAfterWake
Data 23.14 = 1
Name 23.15 = Default_NoOnScreenMessage
Data 23.15 = 0

Key 24 = HKEY_LOCAL_MACHINE
SubKey 24 = Software\Hewlett-Packard\One-Touch\Button5
Name 24.1 = Default_Label
Data 24.1 = Ajuda e Apoio 
Name 24.2 = Default_Command
Data 24.2 = CSIDL_WINDOWS\PCHEALTH\HELPCTR\BINARIES\HELPCTR.EXE
Name 24.3 = Default_CommandType
Data 24.3 = 0
Name 24.4 = Default_Parameter
Data 24.4 = 
Name 24.5 = Default_Action
Data 24.5 =
Name 24.6 = Default_FirstUse
Data 24.6 = 1
Name 24.7 = ScanCode
Data 24.7 = 0x72
Name 24.8 = SpecialActionKey
Data 24.8 = 0
Name 24.9 = SpecialActionText
Data 24.9 =
Name 24.10 = IconFile
Data 24.10 = OTBTNS.BMP
Name 24.11 = IconOffset
Data 24.11 = 0
Name 24.12 = System Wake-up
Data 24.12 = On
Name 24.13 = System Wake-up for UnInstall
Data 24.13 = Off
Name 24.14 = Default_Command_1
Data 24.14 = CSIDL_WINDOWS\Help\Windows.chm
Name 24.15 = Default_NoExecuteAfterWake
Data 24.15 = 0
Name 24.16 = Default_NoOnScreenMessage
Data 24.16 = 0

;Touchpad On
Key 25 = HKEY_LOCAL_MACHINE
SubKey 25 = Software\Hewlett-Packard\One-Touch\Button6
Name 25.1 = Default_Label
Data 25.1 = Touchpad Ligado 

; Touchpad Off
Key 26 = HKEY_LOCAL_MACHINE
SubKey 26 = Software\Hewlett-Packard\One-Touch\Button7
Name 26.1 = Default_Label
Data 26.1 = Touchpad Desligado 

Key 27 = HKEY_LOCAL_MACHINE
SubKey 27 = Software\Hewlett-Packard\One-Touch\App1
Name 27.1 = Label
Data 27.1 = Internet Explorer 
Name 27.2 = Command
Data 27.2 = IExplore.EXE
Name 27.3 = Parameter
Data 27.3 =

Key 28 = HKEY_LOCAL_MACHINE
SubKey 28 = Software\Hewlett-Packard\One-Touch\App2
Name 28.1 = Label
Data 28.1 = Notepad 
Name 28.2 = Command
Data 28.2 = Notepad.exe
Name 28.3 = Parameter
Data 28.3 =

Key 29 = HKEY_LOCAL_MACHINE
SubKey 29 = Software\Hewlett-Packard\One-Touch\App3
Name 29.1 = Label
Data 29.1 = Meus Documentos 
Name 29.2 = Command
Data 29.2 = Explorer.exe
Name 29.3 = Parameter
Data 29.3 = CSIDL_PERSONAL

Key 30 = HKEY_LOCAL_MACHINE
SubKey 30 = Software\Hewlett-Packard\One-Touch\App4
Name 30.1 = Label
Data 30.1 = Windows Explorer 
Name 30.2 = Command
Data 30.2 = Explorer.exe
Name 30.3 = Parameter
Data 30.3 =

Key 31 = HKEY_LOCAL_MACHINE
SubKey 31 = Software\Hewlett-Packard\One-Touch\App5
Name 31.1 = Label
Data 31.1 = Minhas Imagens 
Name 31.2 = Command
Data 31.2 = Explorer.exe
Name 31.3 = Parameter
Data 31.3 = CSIDL_MYPICTURES

Key 32 = HKEY_LOCAL_MACHINE
SubKey 32 = Software\Hewlett-Packard\One-Touch\App6
Name 32.1 = Label
Data 32.1 = Outlook Express
Name 32.2 = Command
Data 32.2 = Msimn.exe
Name 32.3 = Parameter
Data 32.3 =

Key 33 = HKEY_LOCAL_MACHINE
SubKey 33 = Software\Hewlett-Packard\One-Touch\App7
Name 33.1 = Label
Data 33.1 = Calculadora 
Name 33.2 = Command
Data 33.2 = Calc.exe
Name 33.3 = Parameter
Data 33.3 =

Key 34 = HKEY_LOCAL_MACHINE
SubKey 34 = Software\Hewlett-Packard\One-Touch\App8
Name 34.1 = Label
Data 34.1 = Tinta 
Name 34.2 = Command
Data 34.2 = MSPaint.exe
Name 34.3 = Parameter
Data 34.3 =

Key 35 = HKEY_LOCAL_MACHINE
SubKey 35 = Software\Hewlett-Packard\One-Touch\App9
Name 35.1 = Label
Data 35.1 = Wordpad 
Name 35.2 = Command
Data 35.2 = Wordpad.exe
Name 35.3 = Parameter
Data 35.3 =

Key 36 = HKEY_LOCAL_MACHINE
SubKey 36 = Software\Hewlett-Packard\One-Touch\App10
Name 36.1 = Label
Data 36.1 = Agenda de Endereços 
Name 36.2 = Command
Data 36.2 = Wab.exe
Name 36.3 = Parameter
Data 36.3 =

Key 37 = HKEY_LOCAL_MACHINE
SubKey 37 = Software\Hewlett-Packard\One-Touch\App11
Name 37.1 = Label
Data 37.1 = CD Player 
Name 37.2 = Command
Data 37.2 = CDPlayer.exe
Name 37.3 = Parameter
Data 37.3 =

Key 38 = HKEY_LOCAL_MACHINE
SubKey 38 = Software\Hewlett-Packard\One-Touch\App12
Name 38.1 = Label
Data 38.1 = Trava Rápida 
Name 38.2 = Command
Data 38.2 = CSIDL_PROGRAM_FILES\HPQ\Notebook Utilities\quiklock.exe
Name 38.3 = Parameter
Data 38.3 =
Name 38.4 = NoExecuteAfterWake
Data 38.4 = 1

Key 39 = HKEY_LOCAL_MACHINE
SubKey 39 = Software\Hewlett-Packard\One-Touch\AppCommand
Name 39.1 = 0x6C
Data 39.1 = F
Name 39.2 = 0x32
Data 39.2 = 7
Name 39.3 = 0x74
Data 39.3 = 5

Key 40 = HKEY_LOCAL_MACHINE
SubKey 40 = Software\Hewlett-Packard\One-Touch
Name 40.1 = InstallPath
Data 40.1 = <DefDir>

Key 41 = HKEY_LOCAL_MACHINE
SubKey 41 = SYSTEM\CurrentControlSet\Services\DKbFltr
Name 41.1 = DisplayName
Data 41.1 = Dritek HotKey Keyboard Filter Driver
Name 41.2 = Group
Data 41.2 = Keyboard Port
Name 41.3 = ImagePath
Data 41.3 = System32\Drivers\DKbFltr.SYS
Name 41.4 = Start
Data 41.4 = 3
DataType 41.4 = REG_DWORD
Name 41.5 = Tag
Data 41.5 = 5
DataType 41.5 = REG_DWORD
Name 41.6 = Type
Data 41.6 = 1
DataType 41.6 = REG_DWORD
Name 41.7 = ErrorControl
Data 41.7 = 0
DataType 41.7 = REG_DWORD

Key 42 = HKEY_LOCAL_MACHINE
SubKey 42 = Software\Microsoft\Windows\CurrentVersion\App Paths\ONETOUCH.EXE
Name 42.1 = Path
Data 42.1 = <DefDir>
Name 42.2 = NULL
Data 42.2 = <DefDir>\ONETOUCH.EXE

[UnInstall]
Key = HKEY_LOCAL_MACHINE
SubKey = QT4HPOT
DisplayName = Botão de Um-Toque 
UninstallString = <Windows>\UnInst32.exe QT4HPOT.UNI
