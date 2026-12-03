#!/usr/bin/env bash
set -euo pipefail

if ! command -v pacman >/dev/null 2>&1; then
  echo "Error: bootstrap.sh currently targets Arch Linux (pacman not found)." >&2
  exit 1
fi

echo "Ensuring base prerequisites (git, base-devel, nushell)..."
sudo pacman -S --needed --noconfirm git base-devel nushell

if ! command -v paru >/dev/null 2>&1 && ! command -v yay >/dev/null 2>&1; then
  echo "No AUR helper found; building paru..."
  tmpdir="$(mktemp -d)"
  trap 'rm -rf "$tmpdir"' EXIT
  git clone https://aur.archlinux.org/paru.git "$tmpdir/paru"
  (cd "$tmpdir/paru" && makepkg -si --noconfirm)
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ "$#" -eq 0 ]; then
  set -- --all
fi

exec nu "$script_dir/install.nu" "$@"
