# Nexonix Linux

## Goal
A bootable, installable GNOME distribution based on Debian stable, with its own name, branding, theme defaults and first-party apps, for the author's own machines (AMD and NVIDIA). First round = phase 1 of `../../ROADMAP.md`: an ISO that boots in a VM, installs to a virtual disk and is branded Nexonix. Real hardware, theme and own apps come in later rounds.

## Features
- ISO that boots on UEFI (BIOS is a bonus) into a live GNOME session, with an "Install Nexonix" launcher.
- Calamares installer with Nexonix branding: slideshow, name, logo, partitioning (whole disk and manual), user creation, installs to disk and boots.
- Identity: `/etc/os-release` (`NAME="Nexonix Linux"`, `ID=nexonix`, `ID_LIKE=debian`), `lsb-release`, hostname, issue files; fastfetch shows the Nexonix name and logo.
- Boot chain branding: GRUB theme, Plymouth splash, login screen background, wallpapers.
- Desktop defaults through dconf/gschema overrides: dark mode, accent, fonts, favourites, wallpaper. Theme and icons plug in later through packages.
- Hardware: AMD works out of the box; NVIDIA gets the proprietary driver installed automatically when an NVIDIA card is detected; non-free firmware included; Secure Boot works by using Debian's signed shim, GRUB and kernel unmodified.
- Own APT repository for Nexonix packages; installed systems receive Nexonix updates and Debian updates through normal `apt`.
- One command builds the ISO from the repository.

## Out of scope
- Own kernel, own drivers, a fork of any Debian package unless unavoidable.
- Rolling release, multiple editions, other desktops, ARM.
- Own Secure Boot signing key and shim (needs Microsoft signing).
- Own package mirror, translations beyond English, an app store.
- Maintaining old releases: only the latest ISO is supported.

## Technical decisions
- Base: Debian stable (13 "trixie" at the time of writing; verify in the first task). See `adr/0001-debian-base.md`.
- Build: `live-build` inside Debian in WSL2 (or a container if WSL2 cannot do it). Config in `build/`, output ISO is never committed.
- Installer: Calamares from Debian repositories, configured and branded through a Nexonix package.
- Behaviour lives in packages built in `Nexonix_Core`: `nexonix-branding`, `nexonix-desktop-settings`, a metapackage `nexonix-desktop` that depends on everything the system should have. See `adr/0002-behaviour-in-packages.md`.
- Test order: QEMU/UEFI on Windows (or Hyper-V/VirtualBox), then a USB stick on real hardware.
- Release artifacts go to GitHub Releases; checksums published with each ISO.

## Current state
Nothing exists yet except these documents. The dev machine is Windows 11 with no Linux environment confirmed; the first task is to find out whether WSL2 can run the build.
