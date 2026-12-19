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
