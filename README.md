# orb-lib

Install Orb for Android or Linux, or add Orb Desktop to a Linux host.

## Orb app

- **Android ARM64.** Download and open `Orb-android-arm64.apk` on your device. Existing installs can update from the Orb sidebar. [Orb app releases](https://github.com/builtbyorb/orb-app/releases/latest)
- **Arch Linux x86_64.** The prebuilt Linux download is pending publication. When a release includes `Orb-linux-x86_64.tar.gz`, extract it and run `./orb`. [Orb app releases](https://github.com/builtbyorb/orb-app/releases)

## Orb Desktop

Orb Desktop is the companion service for the Linux host you manage from Orb. Open the server’s SSH connection screen in the Orb app and choose **Install Orb Desktop**. The host needs Python 3 and a running systemd user manager. Release binaries are available for Linux x86_64 and ARM64. [Orb Desktop install guide](https://github.com/builtbyorb/orb-desktop#install-and-update) · [Orb Desktop releases](https://github.com/builtbyorb/orb-desktop/releases/latest)

## Add the orb-lib channel to pacman

The signed feed is pending. These steps will work once the repository URL, public signing key, and key fingerprint are published here.

1. Download the public signing key and compare its full fingerprint to the published fingerprint. Replace `ORB_LIB_KEY_FILE` and `ORB_LIB_KEY_FINGERPRINT` in these commands with the published values. Trust the key only if the fingerprints match.

   ```sh
   gpg --show-keys --fingerprint ORB_LIB_KEY_FILE
   sudo pacman-key --add ORB_LIB_KEY_FILE
   sudo pacman-key --lsign-key ORB_LIB_KEY_FINGERPRINT
   ```

2. Add this section to `/etc/pacman.conf`, using the published directory URL that serves `orb-lib.db`.

   ```ini
   [orb-lib]
   SigLevel = Required
   Server = <published orb-lib package URL>
   ```

3. Install the Orb client. Future runs of `sudo pacman -Syu` will update it alongside your other Arch packages.

   ```sh
   sudo pacman -Syu orb-app
   ```

The earlier standalone CLI remains available in the [orb-pacman v0.1.0 release](https://github.com/builtbyorb/orb-lib/releases/tag/v0.1.0).
