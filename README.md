# dshell-titlebars

Patched fork of [`omacom/omarchy-hyprland-titlebars`](https://github.com/omacom/omarchy-hyprland-titlebars) (originally forked from Hyprland's `hyprbars`) tailored for **dshell** (`dshell-quickshell` + `dshell-hyprland`).

## dshell Patches & Additions

On top of upstream `omarchy-hyprland-titlebars` (`workspace_tag`, `hyprbars:no_bar = "csd"` via `xdg-decoration`, drawn vector button shapes, `%WINDOW%` targeting, and top-edge resize):

1. **Automatic True-Fullscreen Hiding**:
   - Listens to `Event::bus()->m_events.window.fullscreen` and hides the titlebar (releasing its vertical extent immediately) whenever `FSMODE_FULLSCREEN` is active, without interfering with maximized floating windows.
2. **Per-Window Bar Height Query (`hl.plugin.hyprbars.bar_height_for(addr)`)**:
   - Exposes a Lua helper returning the active titlebar height in logical pixels (`0` when disabled, hidden, CSD, or fullscreen).
   - Used by `dshell-hyprland`'s `conf/floating_snap.lua` so snapped and maximized windows with titlebars never clip under the top bar while CSD windows stay flush.
3. **Live Button Foreground Recoloring (`hl.plugin.hyprbars.set_button_fg(color)`)**:
   - Exposes a Lua helper allowing `dshell-quickshell` (`HyprSettings.qml`) to switch dark/light titlebar icon colors live on theme changes without a full Hyprland reload.

## Build & Install

Requires the Hyprland development headers matching your installed `hyprland` package (`pkg-config --modversion hyprland`).

```bash
chmod +x install.sh
./install.sh
```

This builds `build/titlebars.so` (`Release`, C++23) and atomically installs it to `~/.local/lib/omarchy-hyprland-titlebars/titlebars.so`, which `~/.config/hypr/conf/titlebars.lua` loads automatically.

> **Note:** Hyprland plugins must match the exact Hyprland ABI version. Re-run `./install.sh` after upgrading the `hyprland` package.

## Licenses

- Original `hyprbars` code: BSD-3-Clause ([LICENSE](LICENSE))
- Omarchy and dshell modifications: MIT ([LICENSE.MIT](LICENSE.MIT))
# dshell-titlebars
