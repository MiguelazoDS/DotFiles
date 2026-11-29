# Introduction

This book documents the personal [XMonad](https://xmonad.org) window manager
configuration living in `~/.config/xmonad/`. It is a from-source build that
vendors upstream repos (`xmonad`, `xmonad-contrib`, `xmobar`) and wires them
together with a cabal multi-package project.

## Key facts at a glance

| Aspect | Value |
| ------ | ----- |
| Window manager | XMonad (compiled from vendored source) |
| Mod key | Super (`mod4Mask`) |
| Terminal | WezTerm (`wezterm`) |
| Status bar | xmobar (from vendored source) |
| Workspaces | 7 numbered workspaces |
| Border width | 2 px |
| Desktop environment features | EWMH, `manageDocks` |
| Keyboard layout | Spanish (`es`) set at startup |

## What this config does

- Tiling window management with three layouts: **Grid**, **Monocle** (full
  screen), and **Tall** (mirrored horizontally).
- **Scratchpads** for a floating terminal, the `moc` music player, and
  EasyEffects, each toggled with a hotkey.
- A **xmobar** status bar fed by piped workspace/layout data
  (`UnsafeStdinReader`) and a set of custom shell scripts that render battery,
  memory, disk, CPU, volume, VPN, headset, weather, package updates, and the
  music player state.
- EWMH support (`ewmh`) so tiling plays well with desktop-aware applications.
- Managed floating behavior for dialogs and media players.

## Building and running

```sh
./build          # cabal build
./recompile      # xmonad --recompile && xmonad --restart
```

Reload the configuration in-session with `M-S-r`.

## Reading order

If you are new to this configuration, start with
[Architecture](./architecture.md) to understand the layout of the project,
then read [Keybindings](./keybindings.md) to learn what every hotkey does.
The remaining chapters describe each subsystem in detail.