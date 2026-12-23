# Looks

A **look** is one choice on the Appearance page that sets the whole desktop's appearance:
application theme, icons, cursor, Openbox window theme, glow, dock style, wallpaper and fonts.
Picking one fills in every page; nothing changes until **Apply**, and you can fine-tune any part
first.

## Where looks live

- `/usr/share/kennyde/looks/` (shipped with KennyDE and with themes)
- `~/.local/share/kennyde/looks/` (your own; a look with the same file name wins)

## A look file: `<id>.look`

```ini
[Look]
Name=Kenny Glow Denim
Comment=KennyDE's default: deep denim blue glass with a soft glow
GtkTheme=Kenny-Glow-Denim
IconTheme=Kenny-Glow-Denim
CursorTheme=Kenny-Glow-Denim-Cursors
CursorSize=24
OpenboxTheme=Kenny-Glow-Denim
Glow=true
Wallpaper=/usr/share/backgrounds/kennyde/kennyde-glow-denim-2560x1600.jpg
Font=Inter 11
MonospaceFont=JetBrains Mono 11
```

Every key is optional: what a look leaves out stays as it is.

## Optional folder: `<id>/`

- `preview.png`: the picture on the look's card (otherwise the wallpaper is used)
- `dock/style.conf`: the dock's style, as Cairo-Dock `cairo-dock.conf` groups and keys
  (`[Background]`, `[Indicators]`, `[Labels]`, `[Style]`, `[Dialogs]`). Only the keys listed
  change: the dock's launchers and applets stay as they are. Dock fonts follow the look's `Font`.
- `dock/*` (and `dock/images/`): images the style uses, copied into the dock theme.

A theme package adds its own look by installing `<id>.look` (and its folder) into
`/usr/share/kennyde/looks/`.
