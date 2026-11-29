# Xmobar

The status bar is **xmobar**, built from vendored source and configured in
`xmobarrc.hs`. It is spawned from `xmonad.hs:34`:

```haskell
xmproc <- spawnPipe "xmobar $HOME/.config/xmonad/xmobarrc.hs"
```

The `logHook` (in `xmonad.hs:39-64`) writes piped workspace/layout info via
`UnsafeStdinReader`.

## Window & look

| Setting | Value |
| ------- | ----- |
| Font | FiraCode Nerd Font Bold Normal 11.5 |
| Additional fonts | FiraCode Nerd Font at 12, 15, 20, 12.7 (for fn=0..4 icons) |
| Background | `#f5ebc9` at alpha 75 (translucent) |
| Border | `FullBM 0`, color `#242424`, width 0 |
| Position | Static 1920x29 at (0,0) |
| `lowerOnStart` | True |
| `hideOnStart` | False |
| `allDesktops` / `persistent` | True |

## Commands / data sources

| Command | Interval | Data |
| ------- | -------- | ---- |
| `Com battery` | 10 s | Custom battery script (icon) |
| `BatteryP BAT1` | 10 s | Built-in battery monitor with low/high thresholds |
| `Date` | 10 s | Clock with calendar icon |
| `Cpu` | 10 s | CPU usage with high-threshold coloring |
| `Com mem` | 10 s | Memory + GPU usage script |
| `Com volume` | 1 s | PulseAudio volume/mute script |
| `Com updates` | 600 s | Package update counter script |
| `Com moc` | 5 s | Music player now-playing script |
| `Com weather` | 200 s | OpenWeatherMap current conditions |
| `Com padding` | 1 s | Tray padding icon (matches stalonetray width) |
| `Com headset` | 5 s | Bluetooth headset status |
| `Com disk` | 10 s | Disk usage for `/` and home |
| `Com vpn` | 10 s | VPN interface detection |
| `Run Locks` | — | Workspace lock state (built-in) |
| `UnsafeStdinReader` | — | Piped workspace + layout names |

## Template

The bar template (`xmobarrc.hs:42`) is split at `}{` into left and right
sections:

**Left:** Haskell logo (`fn=3` 20pt Nerd icon), then `%UnsafeStdinReader%`
(workspaces + current layout), then the music player info in yellow.

**Right (in order):** weather, date, VPN, locks, headset, updates, volume,
disk, CPU, memory, custom battery, built-in battery, then the tray padding.

Each segment is styled with powerline-style arrow separators
(`\57526`/`\57524`, `\57524`, `\57526`/`\57524`) and per-widget colors from
`xmobar_scripts/colors`.

## Theming via `xmobar_scripts/colors`

The scripts source this file for their palette:

```bash
bg="#242424"      # dark background used behind icons
fg="#386eab"      # blue (default accent)
fgAlt="#8d8f18"   # yellow-green (accent alt)
fgYellow="#db9a27"# amber (warnings)
fgRed="#db3e2c"   # red (low battery, mute, VPN off, etc.)
songName="#b04c0b"# orange-brown (song titles)
textColor="#e7d7ad" # light cream text
```

## Workspace / layout rendering

`Workspaces.hs` wraps each workspace in an `<action>` (click to switch), and
`Layouts.hs` names each layout with an icon. The `ppCurrent`/`ppHidden`
formatters in `xmonad.hs` color the workspace labels and give the current one
a bottom border, with a special treatment for the `NSP` scratchpad workspace:

- `NSP` is always shown as `◤ NSP ◥` in light-on-dark regardless of state.
- Current workspace: `#8d8f18` fill + 3 px bottom border.
- Hidden with windows: `#db3e2c`.
- Empty hidden: `#e7d7ad`.
- Urgent: wrapped in `!` on dark background.