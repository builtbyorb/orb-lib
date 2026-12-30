# orb-lib

Install Orb for Android or Linux, or add Orb Desktop to a Linux host.

## Orb app

- **Android ARM64.** Download and open `Orb-android-arm64.apk` on your device. Existing installs can update from the Orb sidebar. [Orb app releases](https://github.com/builtbyorb/orb-app/releases/latest)
- **Arch Linux x86_64.** Use the installer below to install Orb through pacman. A standalone Linux archive is also available. [Arch Linux downloads](https://github.com/builtbyorb/orb-lib/releases/tag/arch)

## Orb Desktop

Orb Desktop is the companion service for the Linux host you manage from Orb. Open the server’s SSH connection screen in the Orb app and choose **Install Orb Desktop**. The host needs Python 3 and a running systemd user manager. Release binaries are available for Linux x86_64 and ARM64. [Orb Desktop install guide](https://github.com/builtbyorb/orb-desktop#install-and-update) · [Orb Desktop releases](https://github.com/builtbyorb/orb-desktop/releases/latest)

## Install on Arch Linux

Run these commands on Arch Linux x86_64.

```sh
curl -fLO https://raw.githubusercontent.com/builtbyorb/orb-lib/main/install.sh
bash install.sh
```

The script verifies the Orb signing key and adds the `[orb-lib]` channel. Approve the package list when pacman prompts you. After setup, your usual `sudo pacman -Syu` also updates Orb.

The earlier standalone CLI remains available in the [orb-pacman v0.1.0 release](https://github.com/builtbyorb/orb-lib/releases/tag/v0.1.0).
