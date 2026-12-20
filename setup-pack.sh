#!/usr/bin/env bash
# One-time pack creation. Run this from the root of your (empty) GitHub repo clone.
# Requires: packwiz  (go install github.com/packwiz/packwiz@latest)  and a network connection.
set -euo pipefail

PACK_NAME="Aeronautics SMP"
AUTHOR="Enzo"
MC_VERSION="1.21.1"
# Aeronautics asks for NeoForge 21.1.247 or newer. Keep this identical to
# NEOFORGE_VERSION in server/docker-compose.yml.
NEOFORGE_VERSION="21.1.247"

if ! command -v packwiz >/dev/null; then
  echo "packwiz not found. Install it first: go install github.com/packwiz/packwiz@latest" >&2
  exit 1
fi

if [ -f pack.toml ]; then
  echo "pack.toml already exists, refusing to re-initialize." >&2
  exit 1
fi

packwiz init \
  --name "$PACK_NAME" \
  --author "$AUTHOR" \
  --version "1.0.0" \
  --mc-version "$MC_VERSION" \
  --modloader neoforge \
  --neoforge-version "$NEOFORGE_VERSION"

# Aeronautics declares Create and Sable as required dependencies, and packwiz
# offers to add them automatically. Accept the dependency prompts.
packwiz modrinth add create-aeronautics

# Make sure the dependencies actually landed (no-ops if already added).
packwiz list

cat <<'EOF'

Check the list above. You should see Create Aeronautics, Create, and Sable.
If Create or Sable is missing, add it with a search:
    packwiz modrinth add create
    packwiz modrinth add sable

Then:
    packwiz refresh
    git add -A && git commit -m "Initial pack" && git push
EOF

packwiz refresh
