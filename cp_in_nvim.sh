#!/bin/bash
set -euo pipefail

# 1. Get the real directory of this script, even if sourced or symlinked
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

# 2. Define source and destination clearly
SOURCE="$HOME/.config/nvim/"
DEST="$SCRIPT_DIR"

# 3. Use rsync with "Smart" flags
# -a: Archive (preserves permissions/timestamps)
# -v: Verbose (tells you what it's doing)
# --update: Only copy files if the source is newer than the backup
# --exclude: Don't backup junk like logs or temporary state
rsync -av --update \
    --exclude={".git/","undo/","view/","*.log",".gitignore",".neoconf.json"} \
    "$SOURCE" "$DEST"

echo "✅ Neovim config synced to $DEST"
