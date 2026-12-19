# Nexonix Linux

Debian-based GNOME distribution built with live-build and Calamares. Spec: docs/SPEC.md, plan: docs/TODO.md, discoveries: docs/PROGRESS.md, terms: docs/GLOSSARY.md, decisions: docs/adr/. Project-wide context: ../PRODUCT.md and ../ROADMAP.md.

## Conventions
- Everything Nexonix-specific is a package under `packages/`; the ISO config under `build/` only selects packages. Never edit an image by hand.
- Build output (ISOs, chroots, `.deb` files) is never committed.
- The only developer machine is Windows. Build runs in WSL2; keep the working tree on the Linux filesystem, not `/mnt/c`. Anything not run on a real machine is recorded as unverified in PROGRESS.md.
- Do not use Debian's name or logo as Nexonix branding.
- Code, scripts and docs in English. Default: no comments.
