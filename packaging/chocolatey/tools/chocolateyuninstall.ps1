# Runs the Inno Setup uninstaller registered in Apps & features. It removes the
# files and the Start at login entry; the registry lines below also clear the
# entry for a Start at login written for the user running Chocolatey.
$ErrorActionPreference = 'Stop'
$packageArgs = @{
    PackageName    = $env:ChocolateyPackageName
    SoftwareName   = 'Appninjas ADB*'
    FileType       = 'exe'
    SilentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
    ValidExitCodes = @(0)
}
Uninstall-ChocolateyPackage @packageArgs
Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' `
    -Name 'Appninjas ADB' -ErrorAction SilentlyContinue
Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' `
    -Name 'Appninjas ADB' -ErrorAction SilentlyContinue
