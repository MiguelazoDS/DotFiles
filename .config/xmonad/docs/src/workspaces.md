# Workspaces

Seven numbered workspaces are defined in `lib/Workspaces.hs`
(`myWorkspaces`). They are rendered for xmobar with clickable action tags and
Nerd Font icons.

## Definition

```haskell
workspaceNumber :: Int
workspaceNumber = 7

myWorkspaces :: [String]
myWorkspaces =
  [ "<action=xdotool key super+" ++ show i ++ ">" ++ ws ++ "</action>"
     | (i, ws) <- zip [1 .. workspaceNumber] workspaceList
  ]
```

Each workspace is wrapped in an `<action>` tag that runs
`xdotool key super+<N>`, making the workspace labels **clickable** in xmobar
to switch workspaces.

## Rendering

Every workspace renders as the same icon set, colored by the default theme
color `#242424`:

- `openIcon` — a left bracket glyph (`\57526`, U+E0B6, a "powerline" block)
- `workspaceColor` — a house/desktop icon (`\62060`, U+F26C) in `#e7d7ad` on the theme
  color
- `closeIcon` — a right bracket glyph (`\57524`, U+E0B4)

The visible workspace (current/hidden/empty) styling is applied by the
`logHook` in `xmonad.hs`, which recolors the labels depending on state:

| State | Color | Style |
| ----- | ----- | ----- |
| Current | `#8d8f18` | 3 px bottom border + fill |
| Hidden (with windows) | `#db3e2c` | fill |
| Hidden (no windows) | `#e7d7ad` | fill |
| NSP (scratchpad) | `#e7d7ad` on `#242424` | special bracketed label |

## Switching workspaces

- `M-<Tab>` (default) cycles workspaces.
- Click the workspace label in xmobar (`xdotool key super+N`).
- The `M-<N>` / `M-S-<N>` defaults apply (super+number, shift to move the
  focused window).