# orb-lib

Install Orb for Android or Linux, or add Orb Desktop to a Linux host.

## Orb app

- **Android ARM64.** Download and open `Orb-android-arm64.apk` on your device. Existing installs can update from the Orb sidebar. [Orb app releases](https://github.com/builtbyorb/orb-app/releases/latest)
- **Arch Linux x86_64.** The prebuilt Linux download is pending publication. When a release includes `Orb-linux-x86_64.tar.gz`, extract it and run `./orb`. [Orb app releases](https://github.com/builtbyorb/orb-app/releases)

## Orb Desktop

Orb Desktop is the companion service for the Linux host you manage from Orb. Open the server’s SSH connection screen in the Orb app and choose **Install Orb Desktop**. The host needs Python 3 and a running systemd user manager. Release binaries are available for Linux x86_64 and ARM64. [Orb Desktop install guide](https://github.com/builtbyorb/orb-desktop#install-and-update) · [Orb Desktop releases](https://github.com/builtbyorb/orb-desktop/releases/latest)

## Arch Linux package repository

The signed `[orb-lib]` feed is planned. Once it is live and configured in pacman, `sudo pacman -Syu orb-app` will install the client. This page will also list any Orb Desktop packages and their service setup when available.

The earlier standalone CLI remains available in the [orb-pacman v0.1.0 release](https://github.com/builtbyorb/orb-lib/releases/tag/v0.1.0).
