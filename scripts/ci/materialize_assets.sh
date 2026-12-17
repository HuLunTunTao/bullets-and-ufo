#!/usr/bin/env bash
# One-shot: the GitHub token used to upload text cannot write .github/workflows
# or binary files. This script turns the uploaded text into the real files.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
mkdir -p .github/workflows
cp docs/ci/release.yml .github/workflows/release.yml
for name in combat.png laser.png planes.png start.png vip.png gameplay.gif; do
  base64 -d "docs/media/${name}.b64" > "docs/media/${name}"
  rm -f "docs/media/${name}.b64"
done
rm -f docs/ci/release.yml
file docs/media/start.png | grep -q PNG
file docs/media/combat.png | grep -q PNG
file docs/media/planes.png | grep -q PNG
file docs/media/laser.png | grep -q PNG
file docs/media/vip.png | grep -q PNG
file docs/media/gameplay.gif | grep -q GIF
test -s .github/workflows/release.yml
