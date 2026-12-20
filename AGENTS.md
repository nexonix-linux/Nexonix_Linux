# Nexonix Linux

Debian-based GNOME distribution built with live-build and Calamares. Spec: docs/SPEC.md, plan: docs/TODO.md, discoveries: docs/PROGRESS.md, terms: docs/GLOSSARY.md, decisions: docs/adr/. Project-wide context: ../PRODUCT.md and ../ROADMAP.md.

## Conventions
- Everything Nexonix-specific is a package: system packages live in `../Nexonix_Core` and reach the ISO through the APT repository; only the live-only `nexonix-installer-config` is under `packages/`. The ISO config under `build/` only selects packages. Never edit an image by hand.
- The ISO version is `build/VERSION`; it is not the version of any package.
- Build output (ISOs, chroots, `.deb` files) is never committed.
- The only developer machine is Windows. Build runs in WSL2; keep the working tree on the Linux filesystem, not `/mnt/c`. Anything not run on a real machine is recorded as unverified in PROGRESS.md.
- Do not use Debian's name or logo as Nexonix branding.
- Code, scripts and docs in English. Default: no comments.
