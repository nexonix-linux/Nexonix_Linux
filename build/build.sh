#!/bin/sh
# Run inside Debian (WSL2) as root. Builds on the Linux filesystem and copies the ISO back to build/out/.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
work=${NEXONIX_WORK:-/root/nexonix-build}
mkdir -p "$work" "$src/out"
rsync -a --delete "$src/auto/" "$work/auto/"
sh "$src/../packages/build.sh"
rsync -a --delete "$src/config/" "$work/config/"
cd "$work"
lb clean
lb config
lb build
cp -v "$work"/*.iso "$src/out/"
