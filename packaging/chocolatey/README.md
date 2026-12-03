# Chocolatey

The `adb-tray` package for the [Chocolatey community repository](https://community.chocolatey.org).
It downloads and silently runs the release's Inno Setup installer — the same setup program users
download directly and winget installs. Uninstalling runs its uninstaller, which also removes the
Start at login entry from the registry. It depends on the community `scrcpy` package, which
contains adb.

Publishing is automatic: `.github/workflows/chocolatey.yml` runs after the Release workflow for a
tag, computes the setup program's SHA-256 from the released file, writes the version and checksum
into the package copy being packed, and pushes with the `CHOCOLATEY_API_KEY` repository secret
(the maintainer's Chocolatey account). The version and checksum committed here are templates for
the latest release; the workflow's values win. To publish a release that predates the workflow,
run it by hand (Actions → Chocolatey → Run workflow) and give the version.

A first version of the package waits in Chocolatey's moderation, usually a few days. To test a
package locally on Windows before a release: `choco pack packaging/chocolatey/adb-tray.nuspec`,
then `choco install adb-tray --source .` (set the version and checksum in
`tools/chocolateyinstall.ps1` by hand for that).
