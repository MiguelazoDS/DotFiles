# Xmobar Scripts

The `xmobar_scripts/` directory holds bash scripts that produce the xmobar
markup for each status widget. All of them `source` the shared `colors` file
for the theme palette.

## `colors`

Shared palette sourced by every script:

```bash
bg="#242424"        # dark icon background
fg="#386eab"        # blue accent
fgAlt="#8d8f18"     # yellow-green accent
fgYellow="#db9a27"  # amber / warning
fgRed="#db3e2c"     # red / alarm
songName="#b04c0b"  # song text
textColor="#e7d7ad" # light text
```

## `battery`

Custom battery widget. Reads `acpi` for percentage and charge state.

- **Charging:** shows a battery glyph (full→empty `\uf240`-`\uf244` based on
  percent) plus a plug icon (`\ueb2d`).
- **Discharging:** shows only the battery glyph.
- Wrapped in a powerline arrow with `bg` as the fill.

Run from xmobar every 10 s.

## `volume`

PulseAudio volume widget (`pamixer`).

- **Unmuted:** speaker icon (`U+F028`) + percentage in blue (`fg`).
- **Muted:** mute icon (`U+FA80`) colored red with the text `Mute`.
- Low/mid/high volume all use the speaker icon; only the mute state changes.

Run every 1 s (responsive to volume changes).

## `mem`

Memory widget. Two modes:

- **Bar mode** (no args): RAM used percent (from `free`) with a memory icon
  (`U+EFC5`), plus **GPU memory usage** via `nvidia-smi` (colored red when
  ≥75%).
- **`--details` mode:** pops up a replaceable notification
  (`notify-send.sh -R /tmp/id_file`) for 3 s listing RAM, swap, the top 20
  processes by memory, and their sizes in MiB.

Bound to `M-m` for the details notification.

## `disk`

Disk usage widget. Parses `df -hT`:

- `/` (root, the `ext4` `/srv` mount) shown with a drive icon
- home partition shown with a disk icon
- Wrapped in blue with powerline arrows.

Run every 10 s.

## `updates`

Package update counter. Two modes:

- **Bar mode** (no args): counts updates from `checkupdates` (Arch repos),
  `yay -Qua` (AUR), and optionally a **XanMod kernel** update check against
  `xanmod.org`. If using the LTS kernel (`uname -r | grep lts`), the XanMod
  check is skipped. Shows a check icon (`U+F14A`) in green when up-to-date, or
  a warning triangle (`U+F071`) in amber with the count.
- **`updates` mode:** notifies whether the system is up to date or lists the
  pending updates (reads `/tmp/updates`). Bound to `M-S-u`.

Run every 600 s.

## `weather`

OpenWeatherMap widget for **Córdoba** (`id=3860259`, metric units). The API
key is read from `apikey`. Two modes:

- **Bar mode:** current temperature + a condition icon (clear, clouds, rain,
  thunder, snow, mist, etc.).
- **`extended` mode:** notification with current conditions and the 3-hour
  forecast (temp, description, feels-like, wind, humidity), plus an action
  button linking to openweathermap.org. Bound to `M-w`.

Run every 200 s. Forecast data is cached in `/tmp/weather`.

## `headset`

Bluetooth headset indicator. Queries `bluetoothctl info` for `Connected`.

- Connected: headphone glyph (`U+F02CB`) in green-ish (`fgAlt`).
- Disconnected: muted headphone glyph (`U+F07CE`) in red.

Run every 5 s. The matching `M-S-b` binding toggles the headset via
`~/.scripts/bt_headset_toggle`.

## `moc`

Now-playing widget for the **MOC** music player. Reads `mocp -Q`:

- If a track is playing, shows `song — album`, truncated to ~15 chars with
  `...` when long, plus elapsed/total time.
- If stopped, shows nothing (the moc block is hidden).
- If passed `moc` as an argument, raises a replaceable notification with the
  song name (used by the `M-a` scratchpad flow).

Run every 5 s; displayed in amber (`#db9a27`) in the template.

## `vpn`

VPN indicator. Looks for `tun` or `wg0` interfaces in `ip a`:

- Present: **VPN** label in `fgAlt` (green-ish).
- Absent: **VPN** label in red.

Run every 10 s.

## `padding`

Systray padding. Reads the stalonetray window width via
`xprop -name stalonetray`, generates an XPM icon of that width (transparent
except for 4 solid rows to match the bar), and outputs an `<icon=.../>` tag so
the bar does not overlap the system tray. Height comes from the
`stalonetrayrc` `icon_size` setting. Icon file cached in `/tmp/`.

Run every 1 s so the padding tracks tray size changes.