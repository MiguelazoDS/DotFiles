# Manage Hooks

Manage hooks decide how each new window is placed and floated. Defined in
`lib/ManageHooks.hs` and composed in `xmonad.hs:38`.

## Composition in `xmonad.hs`

```haskell
manageHook = (isFullscreen --> doFullFloat) <+> myManageHook
             <+> manageHook desktopConfig <+> manageDocks
```

1. **`isFullscreen --> doFullFloat`** — any window requesting fullscreen is
   fully floated.
2. **`myManageHook`** — the custom rules below.
3. **`manageHook desktopConfig`** — desktop defaults.
4. **`manageDocks`** — keeps the status bar / dock windows managed.

## `myManageHook`

```haskell
myManageHook =
  composeAll
    [namedScratchpadManageHook myScratchPads]  -- must be first
    <+> myManageHook'
```

The scratchpad hook runs **first** so scratchpad windows are managed before
the placement rule below moves them.

## `myManageHook'`

```haskell
placeHook $ fixed (0.5, 0.5)
```

Every **floating** window is placed at the **center** of the screen
(`XMonad.Hooks.Place`).

### Floating rules

| Match | Rule |
| ----- | ---- |
| `className =? "ffplay"` | Float |
| `appName =? "feh"` | Float (image viewer) |
| `className =? "mpv"` | Float (video player) |
| `title =? "gitk"` | Float |
| `className =? "JDownloader"` | Float |
| `className =? "Yad"` | Float (dialog toolkit) |
| `className =? "ripdrag"` | Float |
| `className =? "firefox"` **and** `appName =? "Places"` | Float |
| `className =? "firefox"` **and** `resource =? "Dialog"` | Float |
| `className =? "firefox"` **and** `title =? "About Mozilla Firefox"` | Float |

These cover media players, image viewers, download managers, and Firefox
popup/dialog windows, all of which benefit from floating instead of being
tiled.