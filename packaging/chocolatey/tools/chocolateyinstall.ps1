# Runs the release's Inno Setup installer silently; the same setup program that
# users download and winget installs.
$ErrorActionPreference = 'Stop'
$version = '1.1.0'
$packageArgs = @{
    PackageName    = $env:ChocolateyPackageName
    FileType       = 'exe'
    Url64bit       = "https://github.com/Dvisious-AB/adb-tray/releases/download/v$version/adb-tray-$version-windows-x64-setup.exe"
    Checksum64     = '823045f98ccd19587f0d8ec4994450232228e02562bfe1b0245598ff65323028'
    ChecksumType64 = 'sha256'
    SilentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
    ValidExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
