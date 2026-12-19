#!/bin/sh
# Boots the ISO in QEMU with UEFI. Needs a display (WSLg). "--disk" boots the installed system without the ISO.
set -eu
disk=/root/nexonix-disk.qcow2
if [ "${1:-}" = --disk ]; then
	set --
else
	iso=${1:-$(cd "$(dirname "$0")" && pwd)/out/live-image-amd64.hybrid.iso}
	set -- -cdrom "$iso" -boot d
fi
[ -f "$disk" ] || qemu-img create -f qcow2 "$disk" 40G
cp -n /usr/share/OVMF/OVMF_VARS_4M.fd /root/nexonix-vars.fd
exec qemu-system-x86_64 -enable-kvm -cpu host -smp 4 -m 3072 \
	-machine q35 \
	-drive if=pflash,format=raw,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd \
	-drive if=pflash,format=raw,file=/root/nexonix-vars.fd \
	-drive file="$disk",if=virtio \
	"$@" \
	-device virtio-serial-pci \
	-chardev qemu-vdagent,id=vdagent,name=vdagent,clipboard=on,mouse=off \
	-device virtserialport,chardev=vdagent,name=com.redhat.spice.0 \
	-device virtio-vga -display gtk -device qemu-xhci -device usb-tablet
