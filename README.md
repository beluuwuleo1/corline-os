# Corline OS

**Corline OS** is an independent Debian-based desktop operating system built around a calm, expressive interface and a choice of desktop workflows.

> **Status:** early development. No installable Corline OS image has been verified and released yet. Treat development images as experimental.

## The Corline experience

Corline applies a shared, dark-first **Material 3 Expressive-inspired** design language to its website and desktop sessions: semantic color roles, clear visual hierarchy, purposeful shape contrast, and motion that supports rather than distracts.

- **KDE Plasma:** the primary desktop, with the Corline Expressive Plasma Global Theme and color scheme.
- **Niri + Noctalia:** an alternative scrollable-tiling desktop with a matching custom Noctalia palette and Corline Niri defaults.
- **Both included:** the standard image installs both desktop sessions. Choose **Plasma (Wayland)** or **Corline Niri** from the SDDM session menu at login. You do not need to reinstall to switch.
- **Debian base:** target 64-bit PCs first, with privacy-respecting defaults and an open development process.

See [the desktop architecture](build/corline/DESKTOPS.md) and the [Material 3 Expressive design system](docs/MATERIAL-3-EXPRESSIVE.md).

## Build foundation and attribution

The initial build foundation uses the source of [SelvaraOS](https://github.com/selvara-os/selvara), pinned to [commit 18d1332a1a2e3e71a40fc293f13eb21349f1ab66](https://github.com/selvara-os/selvara/commit/18d1332a1a2e3e71a40fc293f13eb21349f1ab66). This repository is **not a GitHub fork**. The CI pipeline currently builds that pinned source with a separate Corline overlay; the upstream source is fetched during the build rather than fully vendored into this repository.

SelvaraOS's README identifies its original code as **GNU GPL v3 or later**. Its license and third-party notices are retained in the build source. Corline preserves applicable copyright, license, and third-party notices. SelvaraOS and its contributors are credited for upstream code; Corline branding and original additions are identified separately.

- Upstream project: https://github.com/selvara-os/selvara
- Upstream license: GPL-3.0-or-later
- Pinned upstream revision: `18d1332a1a2e3e71a40fc293f13eb21349f1ab66`

Some upstream artwork has separate licensing terms. Corline must not redistribute artwork unless its license permits it; artwork will be audited and replaced with original Corline assets where needed.

## Installer and firmware

Calamares is the graphical installer. The amd64 ISO is configured for **Legacy BIOS (Syslinux/ISOLINUX)** and **UEFI (GRUB EFI)** boot. CI checks the hybrid ISO boot entries, runs the upstream boot test, and runs the Calamares installation test before publishing a development prerelease. The installed system's bootloader behavior on physical hardware still needs validation in both firmware modes.

## Website

The responsive website is maintained in [`docs/`](docs/) and deployed by GitHub Actions. It shares the same Corline design roles and explains both desktop sessions.

## Build pipeline

The workflow in `.github/workflows/corline-build.yml` builds the pinned source on GitHub-hosted Linux runners, runs validation and VM tests, creates a SHA-256 checksum, and publishes the ISO and build metadata as a GitHub prerelease. You can also start it manually from **Actions**.

The first successful image will be a development build, not a stable release.
