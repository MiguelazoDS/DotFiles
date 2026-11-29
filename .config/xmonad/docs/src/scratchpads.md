# Scratchpads

Three named scratchpads are defined in `lib/Scratchpads.hs` and registered via
`namedScratchpadManageHook` in the manage hook.

## The scratchpads

| Name | Toggle key | App |
| ---- | ---------- | --- |
| `terminal` | `M-u` | WezTerm with class `scratchpad` |
| `moc` | `M-a` | WezTerm running `mocp`, class `moc` |
| `easyeffects` | `M-p` | EasyEffects audio equalizer |

## Definition

```haskell
myScratchPads :: [NamedScratchpad]
myScratchPads =
  [ NS "terminal" spawnTerm findTerm manageTerm,
    NS "moc" spawnMocp findMocp manageMocp,
    NS "easyeffects" spawnEffects findEffects manageEffects
  ]
```

Each `NS` entry has three parts:

1. **spawn** — the command that starts the app:
   - `wezterm start --class scratchpad`
   - `wezterm start --class=moc --always-new-process 'mocp'`
   - `easyeffects`
2. **find** — the query that identifies the window:
   - `resource =? "scratchpad"`
   - `resource =? "moc"`
   - `resource =? "easyeffects"`
3. **manage** — how to float it:

```haskell
manageTerm  = customFloating $ W.RationalRect x y w h
manageMocp  = customFloating $ W.RationalRect x y w h
manageEffects = customFloating $ W.RationalRect x y w h
```

## Geometry

All three scratchpads share the same floating rectangle, defined by:

```haskell
x = 0.02
y = 0.02
w = 0.96
h = 0.96
```

So each scratchpad floats at 2% from the top-left and covers **96% of the
screen** — effectively a centered overlay window.

## Behavior

Pressing the toggle key repeatedly shows and hides the scratchpad. Because the
scratchpad hook is first in `myManageHook` (see [Manage Hooks](./manage_hooks.md)),
these windows are not re-centered by the `placeHook` rule.

The scratchpad workspace shows up as **NSP** in xmobar's workspace list (see
[Workspaces](./workspaces.md) and [Xmobar](./xmobar.md)).