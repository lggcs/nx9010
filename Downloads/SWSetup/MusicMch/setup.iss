[InstallShield Silent]
Version=v5.00.000
File=Response File

[File Transfer]
OverwriteReadOnly=NoToAll

[DlgOrder]
Dlg0=SdWelcome-0
Count=9
Dlg1=SdLicense-0
Dlg2=AskOptions-0
Dlg3=SdAskDestPath-0
Dlg4=AskOptions-1
Dlg5=SdSelectFolder-0
Dlg6=AskOptions-2
Dlg7=AskOptions-3
Dlg8=SdFinishReboot-0

[SdWelcome-0]
Result=1

[SdLicense-0]
Result=1

[AskOptions-0]
Result=1
Sel-0=0
Sel-1=1

[SdAskDestPath-0]
szDir=C:\Program Files\MUSICMATCH\MUSICMATCH Jukebox
Result=1

[AskOptions-1]
Result=1
Sel-0=1
Sel-1=0
[SdSelectFolder-0]
szFolder=MUSICMATCH
Result=1

[AskOptions-2]
Result=1
Sel-0=1
Sel-1=1
Sel-2=1

[AskOptions-3]
Result=1
Sel-0=1
Sel-1=1
Sel-2=1
Sel-3=1
Sel-4=1
Sel-5=1
Sel-6=1

[Application]
Name=MUSICMATCH Jukebox
Version=7.00.0146
Company=MUSICMATCH
Lang=0009

[SdFinishReboot-0]
Result=1
BootOption=0
