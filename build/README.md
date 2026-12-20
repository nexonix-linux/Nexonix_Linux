# Building the ISO

The ISO takes every Nexonix package except `nexonix-installer-config` from the APT repository, so release a changed package in `Nexonix_Core` and wait for the Pages workflow of `Nexonix_Docs` before building.

Needs Debian 13 with `live-build`, `debootstrap`, `squashfs-tools`, `xorriso`, `rsync`. On Windows use WSL2:

    wsl --install -d Debian --no-launch
    wsl -d Debian --user root -- apt-get install -y live-build debootstrap squashfs-tools xorriso rsync

Build (as root, from any directory; the working tree is kept in `/root/nexonix-build`, on ext4, not on `/mnt/c`):

    wsl -d Debian --user root -- sh "/mnt/c/Workspace/Projects/Programming/Nexonix Project/Nexonix_Linux/build/build.sh"

The ISO lands in `build/out/`.

## Trying a package in a running VM

Build the packages (system packages: `scripts/build.sh` in `Nexonix_Core`, output in its `out/`), then serve them to the VM (QEMU's user network reaches the host at 10.0.2.2):

    wsl -d Debian --user root -- sh "/mnt/c/Workspace/Projects/Programming/Nexonix Project/Nexonix_Core/scripts/build.sh"
    wsl -d Debian --user root -- sh -c "cd '/mnt/c/Workspace/Projects/Programming/Nexonix Project/Nexonix_Core/out' && python3 -m http.server 8000"

In the VM terminal:

    wget http://10.0.2.2:8000/nexonix-welcome_0.1.0_amd64.deb
    sudo apt install ./nexonix-welcome_0.1.0_amd64.deb

## Shared clipboard

`run-vm.sh` connects the guest to the host clipboard through QEMU's `qemu-vdagent`; the guest needs `spice-vdagent` (it is in the ISO package list; in an older install run `sudo apt install spice-vdagent` once and restart the VM). Through WSLg the clipboard reaches Windows as well.
