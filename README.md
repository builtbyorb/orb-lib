# orb-lib

`orb-lib` is the planned Arch Linux package repository for Orb software. The first package will be [orb-app](https://github.com/builtbyorb/orb-app).

Once the signed repository is online, add `[orb-lib]` to pacman’s configuration using the setup instructions published here. Then install Orb with `sudo pacman -Syu orb-app`. Subsequent `sudo pacman -Syu` runs will update installed Orb packages alongside the rest of the system.

The earlier standalone CLI is available in the [orb-pacman v0.1.0 release](https://github.com/builtbyorb/orb-lib/releases/tag/v0.1.0).
