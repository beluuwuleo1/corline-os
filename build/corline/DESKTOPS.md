# Corline OS desktop architecture

Corline ships both desktop sessions together on the same Debian installation. Users do not have to choose one at install time or remove one to try the other.

## KDE Plasma — primary desktop

KDE Plasma is the primary, full-featured desktop. Corline installs the **Corline Expressive** Plasma 6 Global Theme and KDE color scheme, using Material 3's semantic color-role approach and a dark-first palette. The theme is available in Plasma System Settings → Appearance → Global Theme. Breeze remains the underlying widget and window-decoration engine for compatibility; this initial theme layer does not claim every Breeze widget has been replaced by native Material components.

The first implementation emphasizes coordinated surface colors, selected-state hierarchy, readable typography defaults, and restrained window shapes. Do not ship Selvara logos or unlicensed upstream artwork as Corline artwork. Keep upstream copyright and license notices for reused code.

## Niri + Noctalia Shell — alternative desktop

Niri is the scrollable-tiling Wayland compositor. Noctalia Shell provides the panel, dock, launcher, notifications, lock screen, and control center. Corline installs a custom Noctalia palette using Material semantic roles, plus dark-mode defaults. Niri's focus ring and window geometry use the same Corline accent and shape direction.

Both **Plasma (Wayland)** and **Corline Niri** are installed together and appear as separate sessions in SDDM. At the login screen, select the session you want before signing in. Your installed applications and files remain shared between sessions.

## Installer

Calamares installs the combined desktop system. The pinned SelvaraOS build foundation already includes Calamares and its distribution-specific configuration, so the live image must include both `calamares` and `corline-installer` (the branding ID expands to `corline-installer`). Desktop choice is made at the login screen after installation; both sessions are present by default.

## Package sources

The image build uses the Dux Labs OBS repository for Niri and the official Noctalia Debian repository. Repository signing keys are installed with repository-scoped `signed-by` entries; do not replace these with `trusted=yes`. QuickShell comes from Debian Trixie backports.

## Build notes

`prepare-upstream.sh` applies the Corline package/repository and theme overlay to the pinned upstream checkout before the ISO is built. The implementation and its design rationale are documented in [MATERIAL-3-EXPRESSIVE.md](../../docs/MATERIAL-3-EXPRESSIVE.md).
