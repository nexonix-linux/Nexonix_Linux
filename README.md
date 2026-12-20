# Nexonix Linux

<p align="center">
  <img src="assets/icon/icon.svg" alt="Nexonix Clipboard icon" width="128">
</p>

A Debian-based GNOME distribution where the system, theme, icons and apps are designed as one piece, instead of a stock GNOME with a new wallpaper.

## Overview

Nexonix Linux is a hobby-grade but real distribution built by one person for daily use on their own AMD and NVIDIA machines. It follows Debian stable and takes updates straight from Debian, so what Nexonix adds stays small: branding, desktop defaults and a few first-party apps, all shipped as `.deb` packages.

The project is early. A branded live ISO builds and boots in a VM. The installer, the theme and real-hardware testing are not done yet, and nothing here has been verified on real hardware. See [docs/TODO.md](docs/TODO.md) for the plan and [docs/PROGRESS.md](docs/PROGRESS.md) for what has been found so far.

## Features

- Live GNOME session on Debian stable, UEFI hybrid ISO
- Nexonix identity: `os-release`, `issue`, fastfetch, boot menu, Plymouth splash, wallpaper and login logo
- Behaviour lives in packages from [Nexonix_Core](https://github.com/nexonix-linux/Nexonix_Core) and the APT repository; the ISO configuration only selects them
- Planned: Calamares installer, desktop defaults, GNOME theme and icon pack, own APT repository, NVIDIA driver auto-install, Secure Boot through Debian's signed shim

## Technologies Used

- [Debian](https://www.debian.org/) stable as the base
- [live-build](https://wiki.debian.org/DebianLive) to build the ISO
- [Calamares](https://calamares.io/) as the installer
- [GNOME](https://www.gnome.org/) on Wayland as the desktop
- Shell scripts and Debian source packages for the build

Nexonix Linux is based on Debian and is not affiliated with or endorsed by the Debian project.

## Project Structure

```
build/       live-build configuration, build.sh and run-vm.sh (ISO output goes to build/out/, never committed)
packages/    the live-only package nexonix-installer-config and build.sh; the other Nexonix packages come from the APT repository
docs/        SPEC, TODO, PROGRESS, GLOSSARY and architecture decisions (docs/adr/)
```

## Getting Started

The build needs Debian 13 with `live-build`, `debootstrap`, `squashfs-tools`, `xorriso` and `rsync`. On Windows, use WSL2 with a Debian distribution and keep the working tree on the Linux filesystem.

1. Install the tools in Debian:

   `apt-get install -y live-build debootstrap squashfs-tools xorriso rsync`

2. Build the packages and the ISO as root:

   `sh build/build.sh`

3. Find the ISO in `build/out/`.

Details for WSL2 and for trying a single package in a running VM are in [build/README.md](build/README.md).

## Usage

Boot the ISO in a UEFI virtual machine, for example with `build/run-vm.sh`, to get the live GNOME session. Installing to disk is not available yet.

## License & Community Guidelines

- [License](LICENSE) — project license.
- [Code of Conduct](CODE_OF_CONDUCT.md) — expected behavior for contributors.
- [Contributing Guide](CONTRIBUTING.md) — how to help the project.
- [Security Policy](SECURITY.md) — reporting security issues.
