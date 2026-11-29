# Architecture

The project is split into a small executable entry point (`xmonad.hs`) and
seven reusable modules under `lib/`. All configuration values are kept in
`lib/Misc.hs`, which the other modules import.

## Project layout

```
~/.config/xmonad/
├── xmonad.hs            # Executable entry point (main-is in the cabal file)
├── lib/
│   ├── Misc.hs          # Applications + Custom records (terminal, browser, mod mask, border)
│   ├── Bindings.hs      # myKeys: all keybindings; myModMask
│   ├── Layouts.hs       # myLayoutHook: Grid / Monocle / Tall layouts
│   ├── ManageHooks.hs   # myManageHook: floating rules + placement
│   ├── Scratchpads.hs   # myScratchPads: named scratchpads
│   ├── StartupHooks.hs  # myStartupHook: programs started on launch
│   └── Workspaces.hs    # myWorkspaces: 7 workspaces with xmobar icons
├── xmobarrc.hs          # xmobar status bar configuration
├── xmobar_scripts/      # Shell scripts that feed data to xmobar
├── xmonad/              # Vendored upstream xmonad source
├── xmonad-contrib/      # Vendored upstream xmonad-contrib source
├── xmobar/              # Vendored upstream xmobar source
├── cabal.project        # Multi-package project referencing all 4 .cabal files
├── xmonad-config.cabal  # The config's own cabal file
├── hie.yaml             # HLS cradle (xmonad-config:exe:xmonad-config)
├── build                # Wrapper: cabal build
├── recompile            # Wrapper: xmonad --recompile && xmonad --restart
├── setup_env            # One-time bootstrap: clone repos, install toolchain, build, deploy
└── clean_env            # Remove all traces of setup_env
```

## Entry point (`xmonad.hs`)

`xmonad.hs:32-74` builds the config by composing `desktopConfig` with custom
overrides:

- **`manageHook`** — `(isFullscreen --> doFullFloat) <+> myManageHook <+>
  manageHook desktopConfig <+> manageDocks`. Fullscreen windows are fully
  floated, then the custom rules run, then dock handling.
- **`logHook`** — `dynamicLogWithPP` sends workspace/layout info to xmobar via
  `UnsafeStdinReader` through a pipe spawned in `main`
  (`spawnPipe "xmobar $HOME/.config/xmonad/xmobarrc.hs"`).
- **`modMask`** — Super (`myModMask custom`).
- **`terminal`** — WezTerm (`myTerminal applications`).
- **`startupHook`**, **`layoutHook`**, **`workspaces`** — delegated to the lib
  modules.
- **`borderWidth`** — 2 px. Borders: focused = `#8d8f18`, normal = `#202020`.
- **`additionalKeysP`** — merges `myKeys` into the default keybindings.

## The `lib/` modules

| Module | Responsibility |
| ------ | -------------- |
| `Misc` | Central definitions: `Applications` (terminal, editor, browser, music, video, file manager) and `Custom` (mod mask, border width) |
| `Bindings` | `myKeys` list of `(String, X ())` bindings, plus `myModMask` |
| `Layouts` | `myLayoutHook` with Grid, Monocle, Tall layouts, spacing, window arranging, no-borders |
| `ManageHooks` | Floating rules for specific apps + center placement for floating windows |
| `Scratchpads` | Three named scratchpads (terminal, moc, easyeffects) |
| `StartupHooks` | Programs spawned once at startup |
| `Workspaces` | The 7 workspaces, rendered with xmobar action tags and icons |

## Data flow

1. `xmonad.hs` `main` spawns xmobar and pipes into it.
2. The `logHook` writes workspace + layout names to the pipe
   (`UnsafeStdinReader`).
3. `xmobarrc.hs` defines the bar template and periodically runs the scripts in
   `xmobar_scripts/`, which emit xmobar markup (icons, colors).
4. `ManageHooks` decides where windows land; `Layouts` decides how they are
   arranged; `Bindings` drives everything from the keyboard.

## Toolchain

- GHC 9.4.8, cabal 3.10.3.0, HLS 2.9.0.1 (via ghcup on Arch Linux).
- `cabal.project` lists packages from all four directories; the config cabal
  file uses `hs-source-dirs: . lib`.