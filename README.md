# Corline OS

**Corline OS** is an independent desktop-OS project focused on a calm, modern desktop experience, thoughtful motion, and a lightweight Debian base.

> **Status:** early bootstrap. No installable Corline OS image has been released yet. Do not install experimental images on a computer containing important data.

## Direction

- Create a distinct Corline identity, desktop presentation, website, and documentation.
- Preserve the fluid motion and interaction quality that inspired the project while creating original Corline styling and artwork.
- Target 64-bit PCs first, with practical performance and privacy-respecting defaults.
- Publish real ISO images, SHA-256 checksums, and build metadata through GitHub Releases after automated build and boot checks.

## Build foundation and attribution

The initial build foundation uses the source of [SelvaraOS](https://github.com/selvara-os/selvara), pinned to [commit 18d1332a1a2e3e71a40fc293f13eb21349f1ab66](https://github.com/selvara-os/selvara/commit/18d1332a1a2e3e71a40fc293f13eb21349f1ab66). This repository is **not a GitHub fork**. The first CI pipeline builds that pinned source with separate Corline distribution branding while source-vendoring and design work are prepared.

SelvaraOS's README identifies its original code as **GNU GPL v3 or later**. Its license and third-party notices are retained in the build source. Corline will preserve applicable copyright, license, and third-party notices. SelvaraOS and its contributors are credited for upstream code; Corline branding and original additions will be identified separately.

- Upstream project: https://github.com/selvara-os/selvara
- Upstream license: GPL-3.0-or-later
- Pinned upstream revision: `18d1332a1a2e3e71a40fc293f13eb21349f1ab66`

Some upstream artwork has separate licensing terms. Corline must not redistribute artwork unless its license permits it; artwork will be audited and replaced with original Corline assets where needed.

## Desktop and installer

The target image contains KDE Plasma as the main desktop and Niri with Noctalia Shell as an alternative session. Users select **Plasma (Wayland)** or **Corline Niri** from the login screen. Calamares is the graphical installer already provided by the pinned build foundation. The amd64 ISO is configured for **Legacy BIOS (Syslinux/ISOLINUX)** and **UEFI (GRUB EFI)** boot, with CI checking that both El Torito boot entries are present before release. The installed system's bootloader installation still needs validation in both firmware modes.

The implementation overlay lives in `build/corline/`: it adds signed package sources for Niri and Noctalia, installs the dual-desktop package set, and places Corline's Niri defaults into the new-user skeleton. See [DESKTOPS.md](build/corline/DESKTOPS.md).

## Website\n\nA responsive Corline-branded website is maintained in [`docs/`](docs/). The Pages workflow deploys it from GitHub Actions. Enable **Settings → Pages → Build and deployment → Source: GitHub Actions** once in the repository settings if Pages has not already been enabled.\n\n## Build pipeline

The workflow in `.github/workflows/corline-build.yml` builds the pinned source on GitHub-hosted Linux runners, runs the ISO boot test, creates a SHA-256 checksum, and publishes the ISO and build metadata as a GitHub prerelease. You can also start it manually from **Actions**.

The first successful image will be a development build, not a stable release.

## Roadmap

- [x] Create the independent Corline OS repository.
- [x] Establish Corline distribution branding and an automated ISO release pipeline.
- [ ] Audit upstream artwork and third-party licenses before vendoring assets.
- [ ] Vendor the permitted upstream source into this repository as an independently maintained codebase.
- [ ] Redesign the desktop shell and system apps with original Corline visual identity.
- [ ] Create the Corline OS website, documentation, and download page.
- [ ] Add install, upgrade, privacy, accessibility, and performance testing.
