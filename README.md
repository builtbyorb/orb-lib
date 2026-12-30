# orb-pacman

`orb-pacman` is a package management CLI for Arch Linux. Its first command upgrades the system through pacman, including the CLI itself.

## Build and install

From this checkout on Arch Linux, build the package as a regular user with `makepkg`, then install the package it prints.

```sh
makepkg
sudo pacman -U ./orb-pacman-0.1.0-1-any.pkg.tar.zst
orb-pacman --help
```

The planned public release will provide a signed package and instructions for trusting the Orb signing key and configuring the Orb package repository.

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
