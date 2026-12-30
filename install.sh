#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release
if [[ "${ID:-}" != arch ]]; then
    printf 'This installer is for Arch Linux.\n' >&2
    exit 1
fi

server=https://github.com/builtbyorb/orb-lib/releases/download/arch
key_url=https://github.com/builtbyorb/orb-lib/releases/download/v0.1.0/orb-pacman-signing-key.asc
fingerprint=3BFD2F6FA68866BC3F63FB0C1933D55F82B4A280
curl_options=(--fail --silent --show-error --location --proto '=https')

if ! curl "${curl_options[@]}" --head --output /dev/null "$server/orb-lib.db" ||
   ! curl "${curl_options[@]}" --head --output /dev/null "$server/orb-lib.db.sig"; then
    printf 'The signed orb-lib channel is unavailable. No system changes were made.\n' >&2
    exit 1
fi

work_dir=$(mktemp -d)
trap 'rm -rf -- "$work_dir"' EXIT
key_file="$work_dir/orb-signing-key.asc"
curl "${curl_options[@]}" --output "$key_file" "$key_url"

key_info=$(gpg --no-options --homedir "$work_dir" --batch --with-colons --show-keys "$key_file")
primary_fingerprints=$(awk -F: '$1 == "pub" { primary = 1 } $1 == "fpr" && primary { print $10; primary = 0 }' <<< "$key_info")
if [[ "$primary_fingerprints" != "$fingerprint" ]]; then
    printf 'The Orb signing key fingerprint did not match. No system changes were made.\n' >&2
    exit 1
fi

sudo flock /etc/pacman.conf bash -s -- "$server" "$key_file" "$fingerprint" <<'CONFIGURE'
set -euo pipefail
server=$1
key_file=$2
fingerprint=$3

repos=$(pacman-conf --repo-list)
if grep -Fxq orb-lib <<< "$repos"; then
    configured_server=$(pacman-conf --repo orb-lib Server)
    signatures=$(pacman-conf --repo orb-lib SigLevel)
    required_signatures=$'PackageRequired\nPackageTrustedOnly\nDatabaseRequired\nDatabaseTrustedOnly'
    if [[ "$configured_server" != "$server" || "$signatures" != "$required_signatures" ]]; then
        printf 'An orb-lib channel with different settings already exists. Review /etc/pacman.conf before continuing.\n' >&2
        exit 1
    fi
fi

pacman-key --add "$key_file"
pacman-key --lsign-key "$fingerprint"

if ! grep -Fxq orb-lib <<< "$repos"; then
    printf '\n[orb-lib]\nSigLevel = Required TrustedOnly\nServer = %s\n' "$server" >> /etc/pacman.conf
fi
CONFIGURE

sudo pacman -Syu --needed orb-lib/orb-app
