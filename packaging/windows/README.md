# Windows installer

`adb-tray.iss` is the [Inno Setup](https://jrsoftware.org/isinfo.php) 6 script that builds
`adb-tray-<version>-windows-x64-setup.exe` from the compiled `adb-tray.exe`. It is the one Windows
installer for every channel: the direct download from a GitHub release, winget
(`packaging/winget`) and Chocolatey (`packaging/chocolatey`).

Build it by hand on Windows with the Rust program already compiled
(`cargo build --locked --release --manifest-path rust/Cargo.toml`):

```powershell
& "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" `
  /DMyAppVersion=1.1.0 /DSourceDir=rust\target\release /Odist packaging\windows\adb-tray.iss
```

CI compiles the installer on every pull request and the release workflow attaches it to the
release. The portable zip stays as an alternative for anyone who prefers no installer.

The installer does not bundle adb or scrcpy. winget and Chocolatey install scrcpy (which contains
adb) as a dependency; a direct download needs them on the PATH, which the manual and the README
say. Neither the setup program nor the program is code-signed, so SmartScreen may warn on first
run.
