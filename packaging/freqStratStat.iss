; freqStratStat installer (Inno Setup 6). Built by packaging\Build-Installer.ps1,
; which stages the program and its libraries in packaging\stage first.
;
; Per-user install, no administrator rights: the program goes to
; %LOCALAPPDATA%\Programs\freqStratStat. It keeps no files of its own - the
; settings (servers, API key, window positions) are in the registry under
; QTinman\stratreader and the trades come from the Freqtrade API - so there
; is no data folder, and uninstalling leaves the settings as they are.

#ifndef AppVersion
  #define AppVersion "0.1.0"
#endif

[Setup]
AppId={{CD1EB80A-54E5-4E72-8457-8E95AAA13146}
AppName=freqStratStat
AppVersion={#AppVersion}
AppVerName=freqStratStat {#AppVersion}
AppPublisher=QTinman
AppPublisherURL=https://github.com/QTinman/freqStratStat
VersionInfoVersion={#AppVersion}
DefaultDirName={localappdata}\Programs\freqStratStat
DisableDirPage=auto
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=dist
OutputBaseFilename=freqStratStat-Setup-{#AppVersion}
SetupIconFile=..\s_black.ico
UninstallDisplayIcon={app}\freqStratStat.exe
UninstallDisplayName=freqStratStat
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
; an update closes a running freqStratStat first, so its files can be replaced
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop icon"

[Files]
Source: "stage\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion

[Icons]
Name: "{autoprograms}\freqStratStat"; Filename: "{app}\freqStratStat.exe"; WorkingDir: "{app}"; Comment: "Strategy statistics for Freqtrade bots"
Name: "{autodesktop}\freqStratStat"; Filename: "{app}\freqStratStat.exe"; WorkingDir: "{app}"; Comment: "Strategy statistics for Freqtrade bots"; Tasks: desktopicon

[Run]
Filename: "{app}\freqStratStat.exe"; WorkingDir: "{app}"; Description: "Start freqStratStat"; Flags: nowait postinstall skipifsilent
