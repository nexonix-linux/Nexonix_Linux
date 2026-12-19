# Derive from Debian stable instead of Ubuntu, Arch or scratch

Status: accepted

From scratch (Linux From Scratch) means owning the kernel build, drivers, security updates and a package system: far beyond a hobby budget. A derivative reuses all of it.

Why not Ubuntu: snap-based defaults, a different installer stack, and stricter trademark rules for derivatives. Editing Ubuntu images by hand with Cubic is also what failed before. Why not Arch or Fedora: rolling or fast-moving bases break more often and demand more attention, and the goal is a system that needs little maintenance. Debian stable changes slowly, has security updates, a signed boot chain, and good tooling for building derivative live images (`live-build`) and installers (Calamares).

Decision: base Nexonix Linux on Debian stable, built with `live-build`, installed with Calamares. Installed systems take updates straight from Debian repositories; Nexonix only ships its own packages.

Consequences: software is older than on rolling distros (newer apps come from Flatpak); the major base upgrade (every two years) is the main recurring work. Branding must not reuse Debian's name or logo.
