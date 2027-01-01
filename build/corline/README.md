# Corline build overlay

This directory is applied to the pinned SelvaraOS source tree by GitHub Actions.

Run locally from the Corline repository root after checking out the pinned upstream source:

```bash
build/corline/prepare-upstream.sh /path/to/selvara-source
```

It configures signed APT repositories for Niri and Noctalia, adds the dual-desktop packages, and installs the Corline Niri session defaults. The upstream live-build configuration already includes Calamares and the branded installer package.

The build currently targets Debian 13 Trixie and amd64. The first ISO must pass the upstream QEMU boot test before it is published as a prerelease.
