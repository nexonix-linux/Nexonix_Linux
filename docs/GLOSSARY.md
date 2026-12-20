# Glossary

- **Base**: Debian stable, the distribution Nexonix Linux is derived from.
- **Derivative**: a distribution that reuses another one's packages and repositories and adds its own.
- **live-build**: Debian tool that builds a live ISO from a config directory. Replaces manual editing of images (Cubic).
- **Live session**: the system booted from the ISO or USB without installing.
- **Calamares**: the graphical installer used in the live session.
- **Core**: the repository `Nexonix_Core`, where the system packages are built and released.
- **Branding package**: `nexonix-branding`, the package that holds names, logos, os-release, GRUB, Plymouth, Calamares branding and wallpapers.
- **Desktop settings package**: `nexonix-desktop-settings`, defaults for GNOME (dconf, gschema overrides, skel files).
- **Metapackage**: `nexonix-desktop`, an empty package that only depends on everything a Nexonix install should have.
- **Nexonix repository**: our own APT repository with Nexonix packages.
- **ISO**: the installable image file produced by the build.
- **Signed chain**: shim, GRUB and kernel signed by Debian; keeping them unmodified is what makes Secure Boot work.
