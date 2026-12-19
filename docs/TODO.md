# TODO

Phases match `../../ROADMAP.md`. Phase 1 is detailed; later phases stay short until phase 1 teaches us what they really need.

## chore: build environment (phase 1)

- [x] chore: prove a stock Debian live ISO builds in WSL2 and boots in a VM
  - Do: check whether WSL2 and a Debian distro are installed (install if not). In the Linux filesystem (not `/mnt/c`) install `live-build`, create `build/` with `lb config` for Debian stable, GNOME desktop (`gnome-core`), `--archive-areas "main contrib non-free-firmware non-free"`, UEFI-capable hybrid ISO, and run `lb build`. Boot the ISO in QEMU with UEFI firmware (or Hyper-V/VirtualBox if QEMU is a bother). Write the exact commands into `build/README.md` and a `build.sh` wrapper. If `lb build` cannot run in WSL2, record why in PROGRESS.md and use a privileged container or a Debian VM instead.
  - Done when: `./build.sh` produces an ISO that reaches a live GNOME desktop in a VM, and the repo contains no ISO or chroot files (`.gitignore`).
  - Check: boot the ISO in the VM; `git status` is clean after a build.

## feat: identity (phase 1)

- [x] feat: add the `nexonix-branding` package with os-release and issue files
  - Do: create `packages/nexonix-branding/` as a Debian source package. It installs `/usr/lib/os-release` data for `NAME="Nexonix Linux"`, `ID=nexonix`, `ID_LIKE=debian`, `VERSION`, `PRETTY_NAME`, `HOME_URL`, `/etc/issue`, a placeholder logo (text wordmark or the Clipboard icon, until the real logo exists) and a fastfetch config with a Nexonix ASCII logo. Handle the fact that `base-files` owns `os-release` (use a diversion or `Provides`, decide and note it in an ADR if non-trivial). Add a script to build all packages into `build/config/packages.chroot/`.
  - Done when: the live session reports `Nexonix Linux` in Settings > About, `cat /etc/os-release` and `fastfetch`.
  - Check: `dpkg-deb --info` on the built package; boot ISO in VM and run `fastfetch`.

- [x] feat: brand the boot chain and login
  - Do: package a GRUB theme, a Plymouth theme and a login background into `nexonix-branding`. Use the Clipboard palette. Placeholder artwork is fine; keep the sources in `packages/nexonix-branding/art/`.
  - Done when: boot menu, splash and login screen show Nexonix, not Debian, in the VM.
  - Check: boot ISO in VM and screenshot each stage.
  - Result: live ISO menu (`build/config/bootloaders/`), Plymouth theme, wallpaper and login logo are done. GNOME 48 has no supported login background, only the logo. GRUB theme and bootloader name of the installed system moved to the phase 3 task below.

## feat: installer (phase 1)

- [ ] feat: install Nexonix to disk with a branded Calamares
  - Do: add `calamares` and a Nexonix Calamares configuration (modules sequence, branding directory with name, logo, colours, and a small slideshow) as `packages/nexonix-installer-config/`. Add an "Install Nexonix" desktop launcher for the live user. Enable UEFI (ESP) partitioning. After install the system must boot, log in with the created user, and show Nexonix branding. Make sure the live-only packages (live-config, the installer launcher) are removed from the installed system.
  - Done when: in a UEFI VM, the whole install runs from the live ISO to a blank virtual disk and the installed system boots into GNOME.
  - Check: install in the VM, reboot without the ISO, log in, run `fastfetch`.

## feat: desktop defaults (phase 2)

- [ ] feat: add `nexonix-desktop-settings` and the `nexonix-desktop` metapackage
  - Do: a gschema override and dconf profile for dark mode, fonts, favourite apps and wallpaper; files in `/etc/skel`; metapackage depending on the desktop, branding, settings and installer config. Switch the ISO package list to the metapackage.
  - Done when: a fresh live session and a fresh install open with the same defaults, set by the package.
  - Check: boot ISO in VM; `gsettings get org.gnome.desktop.interface color-scheme`.

- [ ] chore: extract design tokens and decide the libadwaita recolouring method
  - Do: in `../Nexonix_Theme/` create a single token file from the Clipboard palette (graphite scale, text, accent, status colours, light variant). Test on the VM whether a system-wide `gtk-4.0/gtk.css` with `@define-color` overrides recolours libadwaita apps, and whether the User Themes extension can load a Shell theme. Record the working method in an ADR.
  - Done when: a stock libadwaita app (Calculator) and the Shell show the accent and graphite colours in the VM.
  - Check: screenshots from the VM.

- [ ] feat: add the Nexonix GNOME Shell theme and icon pack v0
  - Do: generate the Shell CSS and libadwaita overrides from the tokens; create the icon pack (first the Nexonix apps and the most visible system icons, inheriting from an existing pack for the rest). Package as `nexonix-theme` and `nexonix-icons`.
  - Done when: default session uses both without any manual step.
  - Check: boot ISO in VM and screenshot desktop, Files, Settings, app grid.

## chore: hardware (phase 3)

- [ ] chore: boot and install on real AMD and NVIDIA machines
  - Do: write the ISO to a USB stick, boot with Secure Boot on and off, install, record what breaks. Add `nvidia-detect` handling so the installed system gets the right NVIDIA driver, and enable non-free firmware. Make the installer pick the driver without the user reading a guide.
  - Done when: the same ISO installs and gives a working desktop with accelerated graphics on one AMD and one NVIDIA machine.
  - Check: run the ISO on both machines; record results in PROGRESS.md.

- [ ] feat: brand GRUB and the UEFI entry of the installed system, add the Plymouth password prompt
  - Do: ship a GRUB theme for the installed system and decide how to change the menu name and UEFI entry (`GRUB_DISTRIBUTOR`, `bootloader-id`) without breaking Secure Boot, which expects Debian's signed shim and GRUB at their Debian paths. Add the password function to the Plymouth script for encrypted disks.
  - Done when: the installed system shows Nexonix in the GRUB menu and the firmware boot list and still boots with Secure Boot on, on real hardware.
  - Check: install on a real machine with Secure Boot enabled.

## feat: own packages and repository (phase 4)

- [ ] feat: publish a Nexonix APT repository and ship Nexonix Clipboard through it
  - Do: build `.deb` files in CI, publish a signed repository (GitHub Pages or a release asset index), add the repository and its key to the ISO and installed systems through a package, and package Nexonix Clipboard. Clipboard needs its Wayland solution first; if it is not ready, ship it anyway marked experimental and say so in the Welcome app.
  - Done when: `apt install nexonix-clipboard` works on an installed system and updates arrive through `apt upgrade`.
  - Check: install in VM, bump the package version, run `apt upgrade`.

## chore: release (phase 6)

- [ ] ci: build the ISO and publish it with checksums
  - Status: workflow written (`.github/workflows/release.yml`), never run on GitHub; the ISO tag is `v<VERSION_ID>` from the branding `os-release`.
  - Do: load the `ci` skill; a workflow that builds packages and the ISO and attaches the ISO and `SHA256SUMS` to a GitHub Release on a tag.
  - Done when: a tag produces a downloadable ISO that boots in a VM.
  - Check: download the release ISO and boot it.
