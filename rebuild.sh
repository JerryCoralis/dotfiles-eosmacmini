#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ln -sfn "$DIR" ~/.dotfiles
nix flake lock "$DIR"   # update flake.lock as you, not as root
exec sudo darwin-rebuild switch --flake ~/.dotfiles#eosmacmini
