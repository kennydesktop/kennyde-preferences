# Desktop Preferences

One place for the look of an Openbox desktop: a replacement for LXAppearance and
ObConf that writes each setting where it actually takes effect.

| Page | Settings | Written to |
|---|---|---|
| Appearance | Application (GTK) theme, icon theme, cursor theme and size | xfconf `xsettings` channel (used by `xfsettingsd`), `~/.config/gtk-3.0/settings.ini`, `~/.gtkrc-2.0`, `~/.icons/default/index.theme`, `~/.Xresources` (`Xcursor.theme`/`Xcursor.size`, merged live), `~/.xprofile` (`XCURSOR_THEME`/`XCURSOR_SIZE`); Openbox is restarted so title bars and the desktop pick up the cursor |
| Fonts | Interface and monospace fonts, text smoothing, menu icon size; Applications Menu (Cairo-Dock GMenu) font | the same, plus Cairo-Dock's `GMenu.conf` (the dock restarts to apply it) |
| Windows | Openbox window theme, title-bar / menu / on-screen-display fonts, number of desktops | `~/.config/openbox/rc.xml`, then `openbox --reconfigure` |
| Keyboard Shortcuts | Openbox shortcuts that run a program (add, edit, remove) | `~/.config/openbox/rc.xml` |
| Compositor | picom: shadows (softness, darkness, offset), transparency (active, inactive, title bars), rounded corners, fading, background blur, backend, VSync | `~/.config/picom/picom.conf` (only the changed lines; comments, rules and blocks are kept; backed up to `picom.conf.bak`), then picom reloads (or starts if it isn't running and Compiz isn't) |

Each page has a live preview: picking an application theme restyles the app itself (with
sample widgets, a row of icons from the chosen icon theme and an area to try the cursor),
the Fonts page shows sample text, and the Windows page draws an active and an inactive
window and a menu in the selected Openbox theme's colours and fonts. Nothing is saved until
you press Apply.

Only settings you change are written. `rc.xml` is backed up to `rc.xml.bak` before each
save, and its comments and other shortcuts (window and desktop actions) are kept.

Why: when `xfsettingsd` is running, it overrides `settings.ini` from xfconf, so tools that
only write `settings.ini` (like LXAppearance) seem to do nothing.

## Install

Dependencies: `python-gobject`, `python-cairo`, `gtk3`, `procps-ng` (pgrep/pkill); optional: `xfconf` (so theme settings stick under `xfsettingsd`), `openbox`, `picom`, `cairo-dock` (Applications Menu settings).

```sh
sudo ln -sf "$PWD/desktop-preferences" /usr/local/bin/desktop-preferences
install -Dm644 desktop-preferences.desktop ~/.local/share/applications/desktop-preferences.desktop
```

## License

GPL-3.0-or-later

### Theme glow (Compositor page)

"Glow in the theme's colour" adds a clearly marked `rules` block to `picom.conf` (picom 13 or newer): the focused window and menus glow in the Openbox theme's colour, inactive windows get a faint glow, and docks/desktop stay unshadowed. The colour comes from `kennyde.glow.color` in the theme's `openbox-3/themerc`, else `window.active.border.color`. Because picom ignores `shadow-exclude` and `active-/inactive-opacity` once rules exist, those are carried into the block. Turning the switch off removes the block. If `picom.conf` already has its own `rules`, the switch is disabled.
