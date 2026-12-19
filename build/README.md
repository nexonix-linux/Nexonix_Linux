# Building the ISO

Needs Debian 13 with `live-build`, `debootstrap`, `squashfs-tools`, `xorriso`, `rsync`. On Windows use WSL2:

    wsl --install -d Debian --no-launch
    wsl -d Debian --user root -- apt-get install -y live-build debootstrap squashfs-tools xorriso rsync

Build (as root, from any directory; the working tree is kept in `/root/nexonix-build`, on ext4, not on `/mnt/c`):

    wsl -d Debian --user root -- sh "/mnt/c/Workspace/Projects/Programming/Nexonix Project/Nexonix_Linux/build/build.sh"

The ISO lands in `build/out/`.
