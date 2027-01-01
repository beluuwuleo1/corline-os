# Corline Material 3 Expressive design system

Corline uses Material 3 Expressive as its design reference across the website, Plasma session, and Niri + Noctalia session. This is an original Corline implementation inspired by the published Material design system; it is not a claim that every third-party desktop widget is a native Material component.

## Design intent

- Dark-first, low-glare surfaces with readable foreground roles.
- A clear primary / secondary / tertiary hierarchy rather than one accent color everywhere.
- Emphasized typography reserved for headlines, selected states, and important actions.
- Shape contrast used to make important controls discoverable; information-dense areas stay restrained.
- Spatial motion for movement and resizing; effects motion for color and opacity.
- Responsive website layouts and desktop configurations that preserve the same semantic color roles.

## Shared palette

| Role | Corline dark value | Use |
|---|---|---|
| Primary | `#BEC6FF` | Main actions and selected states |
| Secondary | `#B9C8E8` | Supporting actions |
| Tertiary | `#EAB8D4` | Small emphasis and expressive accents |
| Error | `#FFB4AB` | Destructive and error states |
| Surface | `#111318` | Main background |
| Surface container | `#1D2028` | Cards and grouped controls |
| On surface | `#E3E2E9` | Main text and icons |
| On surface variant | `#C4C5D3` | Supporting text |
| Outline variant | `#454653` | Subtle separators |

These are Corline's chosen palette values, not copied numeric defaults from Material's generated schemes. The role names follow Material's semantic color model.

## KDE Plasma

The image installs the **Corline Expressive** Plasma 6 Global Theme package and KDE color scheme. Breeze remains the widget and window-decoration engine for compatibility; Corline supplies the semantic palette and defaults. This first implementation does not replace every Breeze control with custom Material widgets. The theme is selectable in System Settings → Appearance → Global Theme.

## Niri + Noctalia

Noctalia loads the matching Corline custom palette from its documented TOML configuration and palette directory. Niri supplies the compositor behavior, window geometry, focus treatment, and key bindings; Noctalia supplies the panel, launcher, notifications, and control center.

## Desktop installation

The development image includes both desktop sessions together. Select **Plasma (Wayland)** or **Corline Niri** in the login screen after installation. Keeping both installed avoids removing one desktop when switching workflows.

## Validation

A build should validate JSON and shell syntax, ensure the theme assets are copied into the live filesystem and user skeleton, and run the existing ISO boot and Calamares checks. A visual review on real Plasma and Noctalia sessions is still required before calling the desktop redesign complete.
