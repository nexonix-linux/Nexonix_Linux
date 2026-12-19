#!/bin/sh
# Boots the ISO in QEMU with UEFI. Needs a display (WSLg). Optional second argument: virtual disk to install onto.
set -eu
iso=${1:-$(cd "$(dirname "$0")" && pwd)/out/live-image-amd64.hybrid.iso}
disk=${2:-/root/nexonix-disk.qcow2}
[ -f "$disk" ] || qemu-img create -f qcow2 "$disk" 40G
cp -n /usr/share/OVMF/OVMF_VARS_4M.fd /root/nexonix-vars.fd
exec qemu-system-x86_64 -enable-kvm -cpu host -smp 4 -m 4096 \
	-machine q35 \
	-drive if=pflash,format=raw,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd \
	-drive if=pflash,format=raw,file=/root/nexonix-vars.fd \
	-drive file="$disk",if=virtio \
	-cdrom "$iso" -boot d \
	-device virtio-vga -display gtk -device qemu-xhci -device usb-tablet
