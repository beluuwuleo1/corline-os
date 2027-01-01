#!/usr/bin/env bash
# Apply Corline's desktop layer to the pinned SelvaraOS build tree.
# This is intentionally idempotent: Actions may re-run the preparation step.
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
RUNNER_TEMP="${RUNNER_TEMP:-$(mktemp -d)}"
UPSTREAM="${1:?usage: prepare-upstream.sh /path/to/selvara-checkout}"
ARCHIVES="$UPSTREAM/build/live-build/config/archives"
PACKAGES="$UPSTREAM/build/live-build/config/package-lists/@DISTRO_ID@.list.chroot"
INCLUDES="$UPSTREAM/build/live-build/config/includes.chroot"

mkdir -p "$ARCHIVES" "$INCLUDES/usr/share/wayland-sessions" "$INCLUDES/etc/skel/.config/niri"

# Explicitly configure both boot modes for the amd64 hybrid ISO:
# ISOLINUX/Syslinux for legacy BIOS and GRUB EFI for UEFI.
BINARY_CONFIG="$UPSTREAM/build/live-build/config/binary"
touch "$BINARY_CONFIG"
grep -q '^LB_BOOTLOADER_BIOS=' "$BINARY_CONFIG" || echo 'LB_BOOTLOADER_BIOS="syslinux"' >> "$BINARY_CONFIG"
grep -q '^LB_BOOTLOADER_EFI=' "$BINARY_CONFIG" || echo 'LB_BOOTLOADER_EFI="grub-efi"' >> "$BINARY_CONFIG"

# The upstream artwork package links its generated KDE colour scheme.
# Use DISTRO_ID (the actual generated filename prefix), not DISTRO_NAME:
# the latter contains spaces ("Corline OS") and breaks debhelper's two-field
# .links syntax when the branding templates are rendered.
ARTWORK_LINKS="$UPSTREAM/packages/distro-artwork/debian/@DISTRO_ID@-artwork.links"
if [[ -f "$ARTWORK_LINKS" ]]; then
  sed -i 's|usr/share/color-schemes/@DISTRO_NAME@Dark.colors|usr/share/color-schemes/@DISTRO_ID@Dark.colors|' "$ARTWORK_LINKS"
else
  echo "Expected artwork links template not found: $ARTWORK_LINKS" >&2
  exit 1
fi

# Trusted, repository-scoped signing keys. Never use trusted=yes.
# These third-party endpoints occasionally return transient 5xx responses.
# Download to files first so a failed HTTP request cannot feed an empty body to GPG.
NIRI_RELEASE_KEY="$RUNNER_TEMP/corline-niri-Release.key"
curl --fail --show-error --location \
  --retry 6 --retry-all-errors --retry-delay 5 --retry-max-time 180 \
  --connect-timeout 20 --max-time 120 \
  https://download.opensuse.org/repositories/home:duxlabs-dev:dux-repo/Debian_13/Release.key \
  --output "$NIRI_RELEASE_KEY"
test -s "$NIRI_RELEASE_KEY"
gpg --batch --show-keys "$NIRI_RELEASE_KEY" >/dev/null
gpg --batch --dearmor --yes --output "$ARCHIVES/corline-niri.key.chroot" "$NIRI_RELEASE_KEY"
test -s "$ARCHIVES/corline-niri.key.chroot"

curl --fail --show-error --location \
  --retry 6 --retry-all-errors --retry-delay 5 --retry-max-time 180 \
  --connect-timeout 20 --max-time 120 \
  https://pkg.noctalia.dev/deb/nickh-archive-keyring.deb \
  --output "$RUNNER_TEMP/noctalia-keyring.deb"
test -s "$RUNNER_TEMP/noctalia-keyring.deb"
mkdir -p "$RUNNER_TEMP/noctalia-keyring"
dpkg-deb -x "$RUNNER_TEMP/noctalia-keyring.deb" "$RUNNER_TEMP/noctalia-keyring"
NOCTALIA_KEY="$(find "$RUNNER_TEMP/noctalia-keyring/usr/share/keyrings" -type f \( -name '*.gpg' -o -name '*.asc' \) -print -quit)"
test -n "$NOCTALIA_KEY"
install -m 0644 "$NOCTALIA_KEY" "$ARCHIVES/corline-noctalia.key.chroot"

cat > "$ARCHIVES/corline-niri.list.chroot" <<'EOF'
deb [signed-by=/etc/apt/trusted.gpg.d/corline-niri.gpg] https://download.opensuse.org/repositories/home:/duxlabs-dev:/dux-repo/Debian_13/ /
EOF
cat > "$ARCHIVES/corline-noctalia.list.chroot" <<'EOF'
deb [signed-by=/etc/apt/trusted.gpg.d/corline-noctalia.gpg] https://pkg.noctalia.dev/deb trixie main
EOF
cat > "$ARCHIVES/corline-backports.list.chroot" <<'EOF'
deb http://deb.debian.org/debian trixie-backports main
EOF

# Install both desktop sessions together so users can switch sessions at SDDM.
# KDE Plasma remains the primary session; Niri + Noctalia is the alternative.
if ! grep -q '^# Corline dual-desktop layer' "$PACKAGES"; then
  cat >> "$PACKAGES" <<'EOF'

# Corline dual-desktop layer: both sessions are installed in the same system.
niri
noctalia
quickshell
fuzzel
foot
xwayland
xdg-desktop-portal-gnome
xdg-desktop-portal-gtk
wl-clipboard
swayidle
brightnessctl
playerctl
grim
slurp
mako-notifier
fonts-roboto
EOF
  # marker keeps the operation idempotent
  sed -i '/^# Corline dual-desktop layer/i\# Corline dual-desktop layer' "$PACKAGES"
fi

# Niri + Noctalia defaults and matching custom Material-role palette.
install -d "$INCLUDES/etc/skel/.config/niri"
install -d "$INCLUDES/etc/skel/.config/noctalia/palettes"
install -m 0644 "$ROOT/niri/config.kdl" "$INCLUDES/etc/skel/.config/niri/config.kdl"
install -m 0644 "$ROOT/noctalia/config.toml" "$INCLUDES/etc/skel/.config/noctalia/config.toml"
install -m 0644 "$ROOT/noctalia/palettes/Corline-Expressive.json" \
  "$INCLUDES/etc/skel/.config/noctalia/palettes/Corline-Expressive.json"
install -m 0644 "$ROOT/sessions/corline-niri.desktop" "$INCLUDES/usr/share/wayland-sessions/corline-niri.desktop"

# KDE Plasma 6: install a selectable Global Theme and the shared color scheme.
KDE_THEME="$INCLUDES/usr/share/plasma/look-and-feel/com.corline.expressive"
install -d "$KDE_THEME/contents" "$INCLUDES/usr/share/color-schemes"
install -m 0644 "$ROOT/kde/Corline-Expressive.colors" \
  "$INCLUDES/usr/share/color-schemes/Corline-Expressive.colors"
install -m 0644 "$ROOT/kde/look-and-feel/metadata.json" "$KDE_THEME/metadata.json"
install -m 0644 "$ROOT/kde/look-and-feel/contents/defaults" "$KDE_THEME/contents/defaults"

# Make Corline's appearance the default for new Plasma profiles while leaving
# the theme selectable/changeable through Plasma System Settings.
install -d "$INCLUDES/etc/skel/.config" "$INCLUDES/etc/xdg"
cat > "$INCLUDES/etc/skel/.config/kdeglobals" <<'EOF'
[KDE]
LookAndFeelPackage=com.corline.expressive

[General]
ColorScheme=Corline-Expressive
EOF
cat > "$INCLUDES/etc/xdg/kdeglobals" <<'EOF'
[KDE]
LookAndFeelPackage=com.corline.expressive

[General]
ColorScheme=Corline-Expressive
EOF

# Make sure the installer remains present in the live environment.
grep -qx 'calamares' "$PACKAGES"
grep -qx '@DISTRO_ID@-installer' "$PACKAGES"

echo "Corline dual-desktop and Expressive theme overlay applied."
