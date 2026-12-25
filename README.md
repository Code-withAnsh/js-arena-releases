# JS Arena: downloads

Installers for the **JS Arena** desktop app (macOS and Windows). This repository holds only the installers and the two
install scripts. It contains no source code.

> **Status: first release not published yet.** The commands below start working when a release appears on the
> [Releases page](https://github.com/Code-withAnsh/js-arena-releases/releases). Until then they print "No published release found".

## Install

macOS (Terminal):

```bash
curl -fsSL https://raw.githubusercontent.com/Code-withAnsh/js-arena-releases/main/install.sh | sh
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/Code-withAnsh/js-arena-releases/main/install.ps1 | iex
```

Or download the file for your computer from the Releases page:

| Computer | File |
| --- | --- |
| Mac with Apple chip (M1, M2, M3...) | `JS-Arena-<version>-mac-arm64.dmg` |
| Mac with Intel chip | `JS-Arena-<version>-mac-x64.dmg` |
| Windows 64-bit | `JS-Arena-<version>-win-setup.exe` |

## First start

The app is not code-signed yet, so your system will warn you the first time:

- **macOS:** open the `.dmg`, drag JS Arena to Applications, then right-click the app and choose **Open**.
- **Windows:** if SmartScreen appears, choose **More info**, then **Run anyway**.

Sign in with Google, GitHub or email. You get one free 3-day trial per person and per computer. After that you need a
license key (one-time ₹299): request it from the admin on WhatsApp from inside the app. Java and Python are included in the
app, nothing else needs to be installed.

Read the install scripts before running them: `install.sh` and `install.ps1` only look up the latest release of this
repository, download the installer for your computer, and open it.
