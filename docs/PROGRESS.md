# Progress notes

Facts for later sessions that the code does not show.

- The dev machine is Windows 11. Package names for the installer and NVIDIA (`calamares`, `nvidia-driver`, `nvidia-detect`) and Secure Boot behaviour still come from knowledge, not from this machine; verify each in the task that first uses it and correct this file.
- NVIDIA and Secure Boot can only be tested on real hardware.
- Verified here: Debian 13 "trixie" in WSL2 builds the ISO with `live-build` 20250505 (about 20 minutes, 1.8 GB ISO, about 12 GB working tree); `/dev/kvm` works in WSL2, so QEMU with KVM and UEFI (OVMF) runs the ISO in a WSLg window. A QEMU started from a one-shot `wsl` command dies with the session (SIGHUP); keep the `wsl` process alive.
- live-build copies `os-release` into a plain `/etc/os-release` and keeps it after the build. The hook `build/config/hooks/live/0100-nexonix.hook.chroot` restores the symlink so the package's file wins. Without it the installed system would say Debian.
- `/etc/issue` and `/etc/issue.net` are `base-files` conffiles. They are diverted and replaced by symlinks into `/usr/share/nexonix/`; shipping them as real files under `/etc` makes dpkg prompt and the package stays unconfigured while `lb build` still reports success. Always check `dpkg -l nexonix-branding` shows `ii` after a build.
- The fastfetch system-wide config is `/etc/xdg/fastfetch/config.jsonc`.
- Branding checked by eye in the live session only (GRUB menu, Plymouth, wallpaper, About, fastfetch). Not yet checked: installed system, real hardware, Secure Boot.
- Changing `ID` to `nexonix` may affect tools that match `ID=debian`; none seen so far. `ID_LIKE=debian` and `VERSION_CODENAME=trixie` are kept for that reason.
- The VM needs about 4 GB of RAM; with other heavy programs running Windows ran out of memory once and the VM was killed.
- The ISO now takes Nexonix Welcome from the APT repository (`build/config/archives/nexonix.{list,key}.chroot`), not from a sibling folder. The repository is HTTPS, so the chroot needs `ca-certificates` from debootstrap (`--debootstrap-options "--include=ca-certificates"`); without it `apt update` fails on the certificate and `lb build` stops with "Unable to locate package nexonix-welcome". `lb clean` keeps the debootstrap cache, so after changing that option delete `/root/nexonix-build/cache` once. Checked: a build from scratch takes about 18 minutes and the four Nexonix packages end up `ii`.
- The squashfs is already xz; setting `--chroot-squashfs-compression-type xz` changes nothing. The ISO is 1.80 GiB against the 2 GiB limit of a GitHub release asset, so about 200 MiB of room. Firmware packages and `gnome-core` are the biggest levers if it grows; the release workflow fails early when the ISO reaches 2 GiB.
- The release workflow and the Docker build of the ISO (`docker run --privileged debian:13`) have not run on GitHub yet.

Inventory of "Debian" in the installed system (static, from the built chroot and the Calamares config; nothing below was seen in a running installed system yet).

- UEFI entry and `EFI/` folder: `bootloaderEntryName: Debian` in `packages/nexonix-installer-config/.../branding.desc` (kept on purpose for Secure Boot). Certain.
- GRUB look: `/etc/grub.d/05_debian_theme` runs when no `GRUB_BACKGROUND` or theme is set and paints the traditional blue menu with the desktop-base `desktop-grub` image (`desktop-base` is installed and its alternatives point at Debian's `ceratopsian-theme`). Nothing of ours reaches the installed GRUB: the live-menu theme is in `build/config/bootloaders/`, which only the ISO uses. Certain.
- GRUB entry titles: `10_linux` builds them from `GRUB_DISTRIBUTOR`, which Debian's `/etc/default/grub` takes from `lsb_release -i -s`. In the live image `lsb_release -a` already says Nexonix, so entries probably read "Nexonix GNU/Linux". `/etc/default/grub` does not exist in the ISO chroot (GRUB is installed by Calamares from the ISO pool), so this needs one look at the installed system.
- Login screen logo: the compiled GDM database already holds our logo path (`nexonix-logo.svg`), so the logo should be ours. If Debian still shows there, the cause is not the logo and needs a screenshot.
- Other Debian leftovers from `desktop-base` that are not shown by default: wallpapers (our gschema override at 90 wins over its 10), Plymouth themes (ours is the default), `vendor-logos` pointing at Debian's logos, emblems.
- `/etc/os-release`, `/etc/issue`, `lsb_release`: Nexonix in the live image; the installed system copies the same squashfs.
- The installer step order (`bootloader-config`, `grubcfg`, `bootloader`, `packages`, ...) comes from `calamares-settings-debian`; `bootloader.conf` there still has Arch-style placeholders (`/vmlinuz-linux`) that Debian's scripts ignore.
