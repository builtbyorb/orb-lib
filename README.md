# orb-pacman

`orb-pacman` is a package management CLI for Arch Linux. Its first command upgrades the system through pacman, including the CLI itself.

## Install on Arch Linux

For the first install, download the Orb public key and check that its full fingerprint matches `3BFD2F6FA68866BC3F63FB0C1933D55F82B4A280`.

```sh
curl -fLO https://github.com/builtbyorb/orb-pacman/releases/download/v0.1.0/orb-pacman-signing-key.asc
gpg --show-keys --fingerprint orb-pacman-signing-key.asc
```

After verifying the fingerprint, trust the key in pacman and install from the release URL. The key setup is a one-time step. [Arch pacman-key manual](https://man.archlinux.org/man/pacman-key.8.en)

```sh
sudo pacman-key --add orb-pacman-signing-key.asc
sudo pacman-key --lsign-key 3BFD2F6FA68866BC3F63FB0C1933D55F82B4A280
sudo pacman -U https://github.com/builtbyorb/orb-pacman/releases/download/v0.1.0/orb-pacman-0.1.0-1-any.pkg.tar.zst
orb-pacman --help
```

To build from source, run `makepkg` from this checkout as a regular Arch Linux user.

## Update

```sh
orb-pacman update
```

This runs a full Arch upgrade with `pacman -Syu`. Review pacman’s package list before confirming. If the installed `orb-pacman` package has a newer version in a configured repository, pacman upgrades it in the same transaction. Self-update from a public Orb repository will become available once that repository is configured and publishes a newer package. [Arch pacman manual](https://man.archlinux.org/man/pacman.8.en)

## Planned commands

| Command | What it does |
| --- | --- |
| `orb-pacman install orb-app` | Install the Orb client and its package dependencies. |
| `orb-pacman list` | Show the Orb packages installed on this machine and their versions. |
| `orb-pacman info orb-app` | Show the installed version and the candidate version from the local package database. |
| `orb-pacman remove orb-app` | Remove the Orb package while keeping user settings and data. |

The first application package will be `orb-app`, with the `orb` executable, desktop launcher, and icon. [Existing Linux installer](https://github.com/builtbyorb/orb-app/blob/main/linux/install.sh)
