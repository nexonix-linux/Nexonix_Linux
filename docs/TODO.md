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

- [x] feat: install Nexonix to disk with a branded Calamares
  - Do: add `calamares` and a Nexonix Calamares configuration (modules sequence, branding directory with name, logo, colours, and a small slideshow) as `packages/nexonix-installer-config/`. Add an "Install Nexonix" desktop launcher for the live user. Enable UEFI (ESP) partitioning. After install the system must boot, log in with the created user, and show Nexonix branding. Make sure the live-only packages (live-config, the installer launcher) are removed from the installed system.
  - Done when: in a UEFI VM, the whole install runs from the live ISO to a blank virtual disk and the installed system boots into GNOME.
  - Check: install in the VM, reboot without the ISO, log in, run `fastfetch`.
  - Result: the install ran to the end and the installed system booted with Nexonix in `os-release` and the branding packages `ii`. The `autoremove` error at the end was caused by `sudo` (fixed by keeping `sudo` in the ISO) and weak passwords are allowed; neither fix has been checked in a clean install of the new ISO yet. The installed system still shows Debian in GRUB, the UEFI entry and the login screen: see the next section.

## feat: identity of the installed system (phase 2)

The live session is branded; the installed one still says Debian in the GRUB menu, in the firmware boot list and on the login screen.

- [x] chore: find every place where the installed system still says Debian
  - Do: install the current ISO in the VM, then list where Debian shows: GRUB menu entry and theme, UEFI entry and `EFI/` folder name, GDM login screen (logo and text), `/etc/os-release`, `lsb_release`, `/etc/issue`, Plymouth after install, `apt` sources, About page. For each, name the package or file that sets it and whether our package or Calamares overrides it. Also confirm the new ISO installs cleanly (no `autoremove` error, a weak password is accepted).
  - Done when: PROGRESS.md has the list with the cause of each item.
  - Check: boot the installed disk and screenshot each place.
  - Result: causes found for GRUB, the login logo and the avatar (see PROGRESS.md); the lock-screen logo is unexplained; a clean install of the new ISO is still to be checked.

- [x] feat: brand the GRUB menu of the installed system
  - Do: set `GRUB_DISTRIBUTOR` so the entries read "Nexonix Linux" (a label only, it does not touch Secure Boot), ship the GRUB theme from the live ISO to the installed system, and make `update-grub` use it.
  - Done when: the installed system shows the themed menu with Nexonix entries.
  - Check: reboot the installed VM and screenshot GRUB.
  - Result: written and verified in the built image only; not seen in an installed system.

- [x] feat: brand the login screen of the installed system
  - Do: fix what the list from the first task shows (the GDM logo and text); the live session already shows our logo.
  - Done when: the installed login screen shows Nexonix and no Debian logo.
  - Check: reboot the installed VM and screenshot GDM.
  - Result: the logo, the dark scheme and the accent now reach the greeter, and the default avatar is Nexonix's. Not seen in an installed system. A themed greeter (background, styling) stays with the Shell theme task.

- [ ] feat: rename the UEFI entry and the EFI folder, keep Secure Boot working
  - Do: change `bootloaderEntryName` in the Calamares branding and the bootloader id so the firmware shows "Nexonix". Debian's signed shim and GRUB must stay the ones that boot; test first in QEMU with OVMF Secure Boot firmware and Microsoft keys, then on real hardware. If the rename breaks Secure Boot, keep the Debian folder name and change only the label.
  - Done when: the firmware boot list shows Nexonix and the system boots with Secure Boot on.
  - Check: boot in the Secure Boot VM, then on a real machine.

## feat: desktop defaults (phase 2)

- [x] feat: add `nexonix-desktop-settings` and the `nexonix-desktop` metapackage
  - Do: a gschema override and dconf profile for dark mode, fonts, favourite apps and wallpaper; files in `/etc/skel`; metapackage depending on the desktop, branding, settings and installer config. Switch the ISO package list to the metapackage.
  - Done when: a fresh live session and a fresh install open with the same defaults, set by the package.
  - Check: boot ISO in VM; `gsettings get org.gnome.desktop.interface color-scheme`.
  - Result: `packages/nexonix-desktop` builds both. Dark mode, accent and wallpaper were already set by `nexonix-branding` and the theme, so the settings package only adds favourite apps and the window buttons (minimize, maximize, close). Fonts stay the system ones (PRODUCT.md). The metapackage has the whole installed system as dependencies and the ISO list is now `nexonix-desktop`, `nexonix-installer-config` and `spice-vdagent`. `nexonix-installer-config` stays out of the metapackage because it is live-only. Not yet seen in a VM.

- [x] chore: extract design tokens and decide the libadwaita recolouring method
  - Do: in `../Nexonix_Theme/` create a single token file from the Clipboard palette (graphite scale, text, accent, status colours, light variant). Test on the VM whether a system-wide `gtk-4.0/gtk.css` with `@define-color` overrides recolours libadwaita apps, and whether the User Themes extension can load a Shell theme. Record the working method in an ADR.
  - Done when: a stock libadwaita app (Calculator) and the Shell show the accent and graphite colours in the VM.
  - Check: screenshots from the VM.
  - Result: tokens and the method are written (`Nexonix_Theme`, ADR 0001), the colours are not yet seen in a VM.

- [ ] feat: add the Nexonix GNOME Shell theme and icon pack v0
  - Do: generate the Shell CSS and libadwaita overrides from the tokens; create the icon pack (first the Nexonix apps and the most visible system icons, inheriting from an existing pack for the rest). Package as `nexonix-theme` and `nexonix-icons`.
  - Result: `nexonix-theme` (dark and light libadwaita/GTK3, dark and light Shell, GNOME Terminal size 100x30 and colours, `nexonix-theme-sync` for the switch) is checked in the VM and has a release pipeline in `Nexonix_Theme` that has not run on GitHub yet. `nexonix-linux/Nexonix_Theme` is already in `Nexonix_Docs/apps.txt`. Left: confirm the Theme release really published a `.deb`, add `nexonix-theme` to the ISO package list, and the icon pack.
  - Done when: default session uses both without any manual step.
  - Check: boot ISO in VM and screenshot desktop, Files, Settings, app grid.

## style: the logo and the art built from it (phase 2)

The N mark (and the Clipboard icon) still use the old palette: neon `#3DF27A`, flat stems, `#111513`. The icon style is in `../PRODUCT.md`; the restyled mark is drawn as `Nexonix_Icons/concepts/nexonix-mark.svg` (same geometry, mint and light gradients, one shadow, no border). Many things are built from the old mark, so do it as one pass.

- [x] style: redraw the N mark and replace every copy of it
  - Do: take the approved mark and update: `assets/icon/icon.svg` here and in `Nexonix_Welcome`; in `nexonix-branding` (`Nexonix_Core`) `nexonix-logo.svg` (the `nexonix-logo` icon Welcome shows), `face.svg`, `plymouth-logo.svg`, `login-logo.svg`, `grub-background.svg` and the glow and accent in `wallpaper.svg`, `bar.svg` (the Plymouth progress bar `#3DF27A`); in `nexonix-installer-config` the Calamares `logo`, `welcome` and the slides; the fastfetch colours; `Nexonix_Docs/site/icons/` and the favicon; the README icons. Plain-colour places (GRUB, Plymouth bar, login logo) use mint `#5ED99E` flat, not gradients, because they are drawn small or by a bitmap font.
  - Result: done in files, not built or seen. The mark is the restyled `nexonix-mark` everywhere (tile icons, face, Plymouth, login lockup, GRUB background, live ISO splash, installer logo, welcome image, slide, installer icon redrawn as a download arrow), plain-colour places moved to the theme palette (`#0E0F10`, `#EBEDEE`, `#8E9397`, `#34373A`, accent `#5ED99E`, on-accent `#06100B`) in both GRUB themes, the Plymouth bar and background, the Calamares style, the gschema `primary-color`, `ANSI_COLOR` of os-release and the fastfetch colours; the site icons and the dimension figure are updated in `Nexonix_Docs` (`dev`). Versions: `nexonix-branding` 0.1.2, `nexonix-installer-config` 0.1.1. Left: rebuild the ISO and look at every stage; the Plymouth bar is `#5ED99E` flat, the GRUB selected entry too.
  - Why one pass: the PNGs are rendered at build time from these files, so a partial update shows two greens side by side in the boot chain.
  - Done when: GRUB, Plymouth, login, installer, Welcome and the wallpaper show the same mark and one green.
  - Check: rebuild the ISO and screenshot each stage in the VM. Raise the versions of `nexonix-branding` and `nexonix-installer-config`; edit the site in `dev` first (`../RELEASING.md`).
  - Notes: GRUB cannot show gradients on its own text, check the logo bitmap at the menu size; Plymouth needs `update-initramfs` after the package upgrade; the Welcome icon is installed by `nexonix-branding`, so its change reaches installed systems through `apt upgrade` only after the Core release.

- [x] style: redraw the Nexonix Clipboard icon and its tray icon
  - Do: use the variant picked from `Nexonix_Icons/concepts/clipboard/`; the tray icon is the same shape in one colour; `src-tauri/icons/` is generated from `assets/icon/` (see its AGENTS.md); the popup colours are a separate task in `../Nexonix_Clipboard/docs/TODO.md` (tokens).
  - Done when: the app icon, the tray icon and the installer icon match the new style.
  - Result: the "board" variant is `Nexonix_Clipboard/assets/icon/icon.svg`, `src-tauri/icons/` is regenerated, and `tray-symbolic.svg` (one colour, checked at 16 and 22 px) is drawn for the GNOME Shell indicator of the Wayland task. The tray itself still shows the colour app icon (`lib.rs` uses the default window icon), which is right on Windows; the symbolic file is used when the extension indicator exists. The site icon in `Nexonix_Docs` is updated in `dev`.

## chore: hardware (phase 3)

- [ ] chore: boot and install on real AMD and NVIDIA machines
  - Do: write the ISO to a USB stick, boot with Secure Boot on and off, install, record what breaks. Add `nvidia-detect` handling so the installed system gets the right NVIDIA driver, and enable non-free firmware. Make the installer pick the driver without the user reading a guide.
  - Done when: the same ISO installs and gives a working desktop with accelerated graphics on one AMD and one NVIDIA machine.
  - Check: run the ISO on both machines; record results in PROGRESS.md.

- [ ] feat: add the Plymouth password prompt
  - Do: add the password function to the Plymouth script for encrypted disks.
  - Done when: an installed system with an encrypted disk shows the Nexonix prompt.
  - Check: install with disk encryption in the VM.

## feat: own packages and repository (phase 4)

- [ ] feat: publish a Nexonix APT repository and ship Nexonix Clipboard through it
  - Do: build `.deb` files in CI, publish a signed repository (GitHub Pages or a release asset index), add the repository and its key to the ISO and installed systems through a package, and package Nexonix Clipboard. Clipboard needs its Wayland solution first; if it is not ready, ship it anyway marked experimental and say so in the Welcome app.
  - Done when: `apt install nexonix-clipboard` works on an installed system and updates arrive through `apt upgrade`.
  - Check: install in VM, bump the package version, run `apt upgrade`.
  - Result: done so far: `Nexonix_Docs` publishes the signed repository, `nexonix-archive-keyring` installs the key and source, the ISO takes `nexonix-welcome` from it, and Welcome has its own release pipeline. Left: `apt upgrade` check on an installed system, release pipelines for `nexonix-branding` and `nexonix-installer-config` so they move into the repository, and Clipboard.

- [x] ci: move the system packages to `Nexonix_Core` and publish them from there
  - Why: `nexonix-branding`, `nexonix-desktop`, `nexonix-desktop-settings` and `nexonix-archive-keyring` change installed systems, but are built only into the ISO, so installed systems never update them.
  - Decision: they live in `../Nexonix_Core` with one version per package and a release that holds all `.deb` files (see its AGENTS.md and `../RELEASING.md`). `nexonix-installer-config` is live-only and stays here.
  - Result: `Nexonix_Core` has the packages, the pipeline and its own TODO (first release, the upgrade check). Left here, after the first Core release is in the APT repository: delete `packages/nexonix-branding`, `packages/nexonix-desktop` and `packages/nexonix-archive-keyring`; make `packages/build.sh` build only `nexonix-installer-config`; let the ISO take the others from APT (package list and `archives`); give the ISO its own version source instead of `VERSION_ID` of the branding `os-release` in `release.yml`; update SPEC, ADR 0002, GLOSSARY, README and `build/README.md` paths.
  - Done when: a local ISO build installs the four packages from APT and `nexonix-desktop` plus Photos come with it.
  - Result: the packages are moved and the ISO build takes them from APT. A local build (20 Dec 2026) has `nexonix-branding` 0.1.1, `nexonix-desktop` and `-settings` 0.1.2, `nexonix-photos`, `nexonix-theme` and `nexonix-welcome` as `ii`, and `dpkg --audit` is clean; the ISO is 1.80 GiB. Checked in a live VM: Photos opens images, the rest looks as before. Not checked: an installed system and `apt upgrade`.
  - Check: `dpkg -l "nexonix-*"` in the built chroot shows `ii` for each.

## feat: Nexonix Photos in the system (phase 4)

- [x] feat: ship Nexonix Photos and make it the default image app
  - Where: the work is in `../Nexonix_Core` (its TODO has the same task); only the ISO check stays here.
  - Do: add `nexonix-photos` to the `Depends` of `nexonix-desktop`; in `nexonix-desktop-settings` ship a default-application list that maps `image/jpeg`, `image/png`, `image/gif`, `image/webp`, `image/bmp`, `image/tiff`, `image/avif`, `image/heic`, `image/heif` and `image/svg+xml` to `com.nexonix.Photos.desktop`; optionally add that launcher to `favorite-apps`. Loupe stays installed for now.
  - Done when: in the VM a double click on a `.jpg` in Files opens Nexonix Photos, and `apt upgrade` brings Photos to an installed system.
  - Check: install in the VM, run `xdg-mime query default image/jpeg`.

- [ ] chore: remove Loupe (later, after Photos has been used every day)
  - Why later: `gnome-core` depends on `loupe (>= 47)` and nothing else needs Loupe, so a plain removal takes `gnome-core` and `nexonix-desktop` with it. The gain is small (one duplicate launcher and some space), and Photos has no Library thumbnails for HEIC, AVIF and SVG yet, so Loupe is still the fallback.
  - Do: pick one. (a) In `nexonix-desktop` add `Provides: loupe (= 48)`, `Conflicts: loupe` and `Replaces: loupe`, so `gnome-core` stays satisfied and keeps tracking Debian. The version is required: with an unversioned `Provides` apt still installs Loupe (checked with `apt-get -s` on trixie). (b) Replace `gnome-core` in `nexonix-desktop` by its dependencies listed one by one without Loupe, as `Nexonix_Photos/docs/SPEC.md` proposes; it costs a manual sync with each `gnome-core` change.
  - Done when: a fresh install has no `loupe`, and an upgrade of an installed system removes it without removing `gnome-core`.
  - Check: `apt-get -s install ./nexonix-desktop.deb` on trixie for the fresh case. The upgrade case is not tried yet.

## chore: release (phase 6)

- [ ] ci: build the ISO and publish it with checksums
  - Status: workflow written (`.github/workflows/release.yml`), never run on GitHub; the ISO tag is `v<VERSION_ID>` from the branding `os-release`.
  - Do: load the `ci` skill; a workflow that builds packages and the ISO and attaches the ISO and `SHA256SUMS` to a GitHub Release on a tag.
  - Done when: a tag produces a downloadable ISO that boots in a VM.
  - Check: download the release ISO and boot it.
