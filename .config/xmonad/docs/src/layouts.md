# Layouts

The layout hook is defined in `lib/Layouts.hs` (`myLayoutHook`). It is
wrapped in several modifiers before the actual layouts are listed.

## The full hook

```haskell
myLayoutHook = avoidStruts $ smartBorders $ mouseResize $ windowArrange $
               mkToggle (NBFULL ?? NOBORDERS ?? EOT) myDefaultLayout
  where
    myDefaultLayout = grid ||| noBorders monocle ||| tall
```

The wrapper stack, from outside in:

1. **`avoidStruts`** — tiles windows around docks/bars (the xmobar status bar).
2. **`smartBorders`** — removes borders on single-window workspaces.
3. **`mouseResize`** — enables resizing floating windows with the mouse.
4. **`windowArrange`** — enables the arrange/de-arrange + move/resize window
   manipulation (bound in [Keybindings](./keybindings.md#moving-and-resizing-floating-windows)).
5. **`mkToggle (NBFULL ?? NOBORDERS ?? EOT)`** — layout toggles:
   - **NBFULL** — fullscreen (no borders) toggle
   - **NOBORDERS** — toggle all borders
   - **EOT** — empty layout toggle (for the toggle mechanism)

## The three layouts

| Layout | Icon | Description |
| ------ | ---- | ----------- |
| **Grid** | `U+F0570` | Grid with up to 12 windows, 16:10 cell ratio, 2 px inner spacing |
| **Monocle** | `U+ED50` | Full-screen single window (up to 20 windows stacked) |
| **Tall** | `U+F503` | Mirrored tall: master on the left, stack on the right, up to 12 windows |

Cycle between them with `M-<Space>`.

### Grid

```haskell
grid = renamed [Replace gridIcon] $ limitWindows 12 $ mySpacing $
       mkToggle (single MIRROR) $ Grid (16 / 10)
```

- `limitWindows 12` — at most 12 windows are tiled; the rest are left
  unmanaged by the layout.
- `mkToggle (single MIRROR)` — the Grid can be mirrored (swap orientation).
- Inner spacing is 2 px (see `mySpacing` below).

### Monocle

```haskell
monocle = renamed [Replace monocleIcon] $ limitWindows 20 Full
```

Full-screen layout. At most 20 windows are shown (all overlapping the same
area, focused one on top).

### Tall (mirrored)

```haskell
tall = renamed [Replace horizontalIcon] $ limitWindows 12 $ mySpacing $
       Mirror $ Tall 1 (3/100) (1/2)
```

- `Tall 1 (3/100) (1/2)` — one master window, shrink/expand delta 3%, master
  area 1/2 of the screen.
- Wrapped in `Mirror` so the master is on the **left**.
- Also spaced 2 px and capped at 12 windows.

## Spacing

```haskell
mySpacing = spacingRaw True (Border 0 0 0 0) True (Border 2 2 2 2) True
```

A uniform 2 px inner gap between windows. The outermost screen edge gets no
padding (the `(Border 0 0 0 0)` outer value); the 2 px border applies to each
window's inner edge.

## Layout messages

- `M-<Space>` — next layout
- `M-C-h` / `M-C-l` — shrink / expand the master area
- `M-C-j` / `M-C-k` — mirror shrink / expand
- `M-S-j` / `M-S-k` — arrange / de-arrange windows (WindowArranger)