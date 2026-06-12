#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
pet_dir="${CODEX_HOME:-$HOME/.codex}/pets/it-24"

mkdir -p "$pet_dir"
cp "$repo_root/pet/pet.json" "$pet_dir/pet.json"
cp "$repo_root/pet/spritesheet.webp" "$pet_dir/spritesheet.webp"

printf 'Installed IT-24 to %s\n' "$pet_dir"
printf 'Refresh custom pets in Codex Settings > Appearance > Pets.\n'
