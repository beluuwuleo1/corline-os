# Corline OS desktop architecture

Corline ships two selectable desktop sessions on the same Debian base.

## KDE Plasma — default

KDE Plasma is the primary, fully featured desktop. The first visual pass should retain the quality and motion language of SelvaraOS while moving the identity to Corline: dark graphite surfaces, restrained violet-blue accents, rounded geometry, coherent spacing, polished transitions, and a unified iconography. Do not ship Selvara logos or unlicensed upstream artwork as Corline artwork. Keep the upstream copyright and license notices for code that is reused.

## Niri + Noctalia Shell — alternative

Niri is the scrollable-tiling Wayland compositor. Noctalia Shell provides the desktop shell: panel, dock, launcher, notifications, lock screen, and settings. The initial configuration is installed into the new-user skeleton at `/etc/skel/.config/niri/config.kdl`; users choose **Corline Niri** in the login manager. KDE remains available as **Plasma (Wayland)**.

The image build uses the Dux Labs OBS repository for the Niri package and the official Noctalia Debian repository. Repository signing keys are installed with repository-scoped `signed-by` entries; do not replace these with `trusted=yes`. QuickShell comes from Debian Trixie backports.

## Installer

Calamares is the graphical installer. The pinned SelvaraOS build foundation already includes Calamares and its distribution-specific configuration, so the live image must include both `calamares` and `corline-installer` (the branding ID expands to `corline-installer`). The installer must create the installed system with both desktop sessions available; desktop selection happens at the SDDM login screen, not by removing one desktop during installation.

## Build notes

`prepare-upstream.sh` applies the Corline package/repository overlay to the pinned upstream checkout before the ISO is built. This overlay is deliberately separate from upstream source so Corline can maintain its own desktop configuration and attribution.
