# Put Nexonix behaviour in packages, not in the ISO

Status: accepted

If branding, theme and defaults are files dropped into the image, a change needs a new ISO and installed systems never get it. Hand edits inside an image also cannot be reproduced.

Decision: the ISO build config only chooses Debian packages and adds the Nexonix repository. Everything Nexonix-specific is a `.deb` built in the repository `Nexonix_Core` (the live-only `nexonix-installer-config` is built here): `nexonix-branding`, `nexonix-desktop-settings`, later the theme, the icon pack and the apps, tied together by the metapackage `nexonix-desktop`. The live session and the installed system get the same packages, so what is tested in the live session is what is installed.

Consequences: need a small APT repository and a package build step (more work in phase 1 than copying files into the image, but it is what lets the system update itself later). Until the repository exists, the build installs local `.deb` files from `build/config/packages.chroot/`.
