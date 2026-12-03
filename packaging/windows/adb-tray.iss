; Inno Setup script for Appninjas ADB (Windows).
;
; Build with Inno Setup 6, passing the version and the folder that holds the
; compiled program:
;
;   ISCC.exe /DMyAppVersion=1.1.0 /DSourceDir=rust\target\release /Odist packaging\windows\adb-tray.iss
;
; The release workflow (.github/workflows/release.yml) does this on every tag,
; and CI builds the installer on every pull request so this script cannot rot.
; The same setup program is what windows users download, what winget installs
; (packaging/winget) and what the Chocolatey package runs
; (packaging/chocolatey).
;
; The program itself needs adb and scrcpy on the PATH. The installer does not
; bundle them: winget and Chocolatey declare scrcpy (which contains adb) as a
; dependency, and the manual at https://appninjas.se/adb/help/en says the same
; for a direct download.

#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\..\rust\target\release"
#endif

#define MyAppName "Appninjas ADB"
#define MyAppExe "adb-tray.exe"
#define MyAppPublisher "Dvisious AB"
#define MyAppUrl "https://appninjas.se/appar/adb"

[Setup]
; The AppId identifies the program across versions; never change it, or
; upgrades become side-by-side installs.
AppId={{4FBA4A41-E673-4AB3-8F8F-3B65E88F062D}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppUrl}
AppSupportURL={#MyAppUrl}
AppUpdatesURL=https://github.com/Dvisious-AB/adb-tray/releases
VersionInfoVersion={#MyAppVersion}
VersionInfoProductName={#MyAppName}
VersionInfoDescription={#MyAppName} setup
; {autopf} follows the install mode the user picks (per machine or per user).
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
LicenseFile=..\..\LICENSE
OutputBaseFilename=adb-tray-{#MyAppVersion}-windows-x64-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; Admin installs per machine; the dialog and the command line can switch to a
; per-user install instead (winget uses the defaults, Chocolatey runs elevated).
PrivilegesRequiredOverridesAllowed=dialog commandline
UninstallDisplayName={#MyAppName}
UninstallDisplayIcon={app}\{#MyAppExe}
; The program is not code-signed, so SmartScreen may warn on first run; there
; is nothing an installer script can do about that.

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "swedish"; MessagesFile: "compiler:Languages\Swedish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\{#MyAppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\NOTICE"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExe}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[Code]
// "Start at login" in the program's menu writes the current user's path to
// the program under the Run key. The uninstaller removes that entry (and Task
// Manager's approval record of it) so nothing points at a deleted program.
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then
  begin
    RegDeleteValue(HKEY_CURRENT_USER,
      'Software\Microsoft\Windows\CurrentVersion\Run', 'Appninjas ADB');
    RegDeleteValue(HKEY_CURRENT_USER,
      'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run',
      'Appninjas ADB');
  end;
end;
