#!/bin/sh
# Run inside Debian (WSL2) as root. Builds every package here and drops the .deb files into the ISO config.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
out=$src/../build/config/packages.chroot
work=${NEXONIX_PKGWORK:-/root/nexonix-pkgs}
rm -rf "$work"
mkdir -p "$out" "$work"
rm -f "$out"/*.deb
for dir in "$src"/*/ "$src"/../../Nexonix_*/; do
	[ -d "$dir/debian" ] || continue
	name=$(basename "$dir")
	rsync -a --exclude .git --exclude target --chmod=D755,F644 "$dir" "$work/$name/"
	chmod 755 "$work/$name/debian/rules"
	(cd "$work/$name" && dpkg-buildpackage -b -us -uc)
done
cp "$work"/*.deb "$out/"
