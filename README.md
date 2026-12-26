# KennyDE Preferences

(formerly Desktop Preferences)

The pages: **Appearance**, **Fonts**, **Desktop** (wallpaper), **Windows** (Openbox), **Effects**
(picom), **Keyboard**, **Startup** (what starts at login: switch items on or off, add your own;
changes go to `~/.config/autostart` as standard XDG overrides) and **Default Apps** (browser, email,
file manager, terminal, editor, images, PDF, video, music, archives; each row sets every file type of
its kind in `~/.config/mimeapps.list`, the terminal goes to `~/.config/xdg-terminals.list`) and **Power**
(sleep, screen off, lid and power button, plugged in and on battery; saved in xfce4-power-manager's
xfconf settings), plus **About** (KennyDE's version and parts, this computer, links, and "Copy details"
for bug reports). The number of desktops lives on the **Desktop** page. On KennyDE it starts from KennyDE's defaults (`/etc/xdg/kennyde`): a new
user sees the settings they actually have, "Reset to defaults" goes back to KennyDE's look, and
your own files in `~/.config` are only written when you change something.

**Looks:** the Appearance page starts with the installed looks. Picking one fills in the theme,
icons, cursor, window theme, glow, dock style, wallpaper and fonts on every page at once; press
Apply to use it, or fine-tune first. **Windows > Remember window sizes / positions** opens apps at the size and place they had when last closed (kenny-winsize, from KennyDE).
**Save current as Look…** keeps the desktop exactly as it is
now (themes, fonts, glow, a copy of the wallpaper, and the dock's style with its images and
separators) as your own look in `~/.local/share/kennyde/looks`, with a preview. How to make a look
by hand: [LOOKS.md](LOOKS.md).

One place for the look of an Openbox desktop: a replacement for LXAppearance and
ObConf that writes each setting where it actually takes effect.

| Page | Settings | Written to |
|---|---|---|
| Appearance | Application (GTK) theme, icon theme, cursor theme and size | xfconf `xsettings` channel (used by `xfsettingsd`), `~/.config/gtk-3.0/settings.ini`, `~/.gtkrc-2.0`, `~/.icons/default/index.theme`, `~/.Xresources` (`Xcursor.theme`/`Xcursor.size`, merged live), old `XCURSOR_*` exports removed from `~/.xprofile` (they froze the cursor at login); the dock and Openbox are restarted so title bars and the desktop pick up the cursor |
| Fonts | Interface and monospace fonts, text smoothing, menu icon size; Applications Menu (Cairo-Dock GMenu) font; Openbox desktop menu fonts | the same, plus Cairo-Dock's `GMenu.conf` (the dock restarts to apply it) |
| Windows | Openbox window theme, title-bar / menu / on-screen-display fonts, number of desktops | `~/.config/openbox/rc.xml`, then `openbox --reconfigure` |
| Keyboard Shortcuts | Openbox shortcuts that run a program (add, edit, remove) | `~/.config/openbox/rc.xml` |
| Compositor | picom: shadows (softness, darkness, offset), transparency (active, inactive, title bars), rounded corners, fading, background blur, backend, VSync | `~/.config/picom/picom.conf` (only the changed lines; comments, rules and blocks are kept; backed up to `picom.conf.bak`), then picom reloads (or starts if it isn't running and Compiz isn't) |
| Wallpaper | Desktop background: image (thumbnails of a folder, or any file), how it fits (fill, fit, centre, stretch, tile) and the colour around it, with a live preview | set with `feh`, which saves it to `~/.fehbg` (run at login) |

Each page has a live preview: picking an application theme restyles the app itself (with
sample widgets, a row of icons from the chosen icon theme and an area to try the cursor),
the Fonts page shows sample text, and the Windows page draws an active and an inactive
window and a menu in the selected Openbox theme's colours and fonts. Nothing is saved until
you press Apply.

Every page has a **Reset to defaults** button that fills in Arch's stock settings for that page (GTK: Adwaita themes, Sans 10, slight hinting, greyscale smoothing; Openbox and picom: the values in `/etc/xdg/openbox/rc.xml` and `/etc/xdg/picom.conf`). It lists what will change and asks first, and nothing is saved until you press Apply.

Only settings you change are written. `rc.xml` is backed up to `rc.xml.bak` before each
save, and its comments and other shortcuts (window and desktop actions) are kept.

Why: when `xfsettingsd` is running, it overrides `settings.ini` from xfconf, so tools that
only write `settings.ini` (like LXAppearance) seem to do nothing.

## Install

Dependencies: `python-gobject`, `python-cairo`, `gtk3`, `procps-ng` (pgrep/pkill); optional: `xfconf` (so theme settings stick under `xfsettingsd`), `openbox`, `picom`, `cairo-dock` (Applications Menu settings).

```sh
sudo ln -sf "$PWD/kennyde-preferences" /usr/local/bin/kennyde-preferences
install -Dm644 kennyde-preferences.desktop ~/.local/share/applications/kennyde-preferences.desktop
install -Dm644 icons/kennyde-preferences.svg ~/.local/share/icons/hicolor/scalable/apps/kennyde-preferences.svg
```

The icon (a glass monitor with three glowing sliders) is from the Kenny Glow icon theme, which
also carries it; the copy in `icons/` is the fallback for other icon themes.

## License

GPL-3.0-or-later
