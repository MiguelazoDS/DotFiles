# Keybindings

All bindings are defined in `lib/Bindings.hs` (`myKeys`) and merged into the
XMonad defaults with `additionalKeysP` in `xmonad.hs:74`.

**Mod key (`M`) = Super** (`mod4Mask`). Combinations use the notation:

- `M-` = Super
- `S-` = Shift
- `C-` = Control

XMonad default bindings (e.g. `M-S-c` to close the focused window, `M-<Tab>`
to cycle workspaces, `M-<Space>` is overridden here) remain active unless
listed below. The bindings below are the custom ones.

## XMonad / system

| Key | Action |
| --- | ------ |
| `M-S-r` | Recompile and restart XMonad (`$HOME/.config/xmonad/recompile`) |
| `M-S-l` | Lock the screen (`betterlockscreen -l dimblur`) |
| `M-e l` | Quit XMonad (`io exitSuccess`) |
| `M-e p` | Power off (`systemctl poweroff`) |
| `M-e s` | Suspend (`systemctl suspend`) |
| `M-e r` | Reboot (`systemctl reboot`) |

## Applications

| Key | Action |
| --- | ------ |
| `M-o` | Open browser (Brave) |
| `M-x` | Kill `mocp` (`kill -9 $(pidof mocp)`) |
| `M-d` | App launcher (`rofi -show drun -show-icons`) |
| `M-n` | Open file browser in the terminal (`yazi`) |
| `M-<Return>` | Open terminal (WezTerm) |
| `M-t` | Open file manager (`pcmanfm`) |

## Notifications

| Key | Action |
| --- | ------ |
| `M-S-u` | Show available system updates as a notification |
| `M-m` | Show detailed memory usage notification (RAM, swap, top processes, GPU) |
| `M-w` | Show extended weather notification (current + 3-hour forecast) |

## Window management

| Key | Action |
| --- | ------ |
| `M-q` | Kill the focused window (`kill1`) |
| `M-S-q` | Kill all windows on the current workspace (`killAll`) |
| `M-r` | Restore 16:9 display: run `~/.scripts/external_monitor` and restart picom |
| `M-c` | Set HDMI-0 to 1920x1080@144 Hz and stop picom |
| `M-<Delete>` | Push the focused floating window back into the tile (`W.sink`) |
| `M-S-<Delete>` | Float the focused window at fullscreen (`W.float ... 1x1`) |
| `M-S-d` | Copy the focused window to all workspaces (`copyToAll`) |
| `M-S-x` | Kill all copies of the focused window except this one (`killAllOtherCopies`) |

## Window navigation

| Key | Action |
| --- | ------ |
| `M-l` | Focus the master window (`W.focusMaster`) |
| `M-j` | Focus the next window (`W.focusDown`) |
| `M-k` | Focus the previous window (`W.focusUp`) |
| `M-<Backspace>` | Promote the focused window to master (`promote`) |
| `M-S-j` | Arrange windows back to the layout grid (`Arrange`) |
| `M-S-k` | De-arrange / reset window arrangement (`DeArrange`) |

### Moving and resizing floating windows

The `WindowArranger` (`XMonad.Layout.WindowArranger`) handles these. Moves and
resizes step by 10 pixels.

| Key | Action |
| --- | ------ |
| `M-<Up>` | Move the focused window up 10 px |
| `M-<Down>` | Move the focused window down 10 px |
| `M-<Right>` | Move the focused window right 10 px |
| `M-<Left>` | Move the focused window left 10 px |
| `M-S-<Up>` | Increase the focused window's size upward |
| `M-S-<Down>` | Increase the focused window's size downward |
| `M-S-<Right>` | Increase the focused window's size to the right |
| `M-S-<Left>` | Increase the focused window's size to the left |
| `M-C-<Up>` | Decrease the focused window's size upward |
| `M-C-<Down>` | Decrease the focused window's size downward |
| `M-C-<Right>` | Decrease the focused window's size to the right |
| `M-C-<Left>` | Decrease the focused window's size to the left |

## Layouts

| Key | Action |
| --- | ------ |
| `M-<Space>` | Switch to the next layout |
| `M-C-h` | Shrink the master area (`Shrink`) |
| `M-C-l` | Expand the master area (`Expand`) |
| `M-C-j` | Mirror shrink |
| `M-C-k` | Mirror expand |

## Scratchpads

| Key | Action |
| --- | ------ |
| `M-a` | Toggle the music player scratchpad (`moc`) |
| `M-u` | Toggle the terminal scratchpad |
| `M-p` | Toggle the EasyEffects scratchpad |

See [Scratchpads](./scratchpads.md).

## Multimedia keys

| Key | Action |
| --- | ------ |
| `M-S-b` | Toggle the Bluetooth headset (`~/.scripts/bt_headset_toggle`) |
| `M-f` | Screenshot selection (`flameshot gui`) |
| `M-S-f` | Screenshot full screen (`flameshot full`) |
| `XF86MonBrightnessUp` | Increase brightness by 5% (`light -A 5`) |
| `XF86MonBrightnessDown` | Decrease brightness by 5% (`light -U 5`) |
| `XF86AudioPlay` | Toggle play/pause (`mocp -G`) |
| `XF86AudioPrev` | Previous track (`mocp -r`) |
| `XF86AudioNext` | Next track (`mocp -f`) |
| `XF86AudioStop` | Stop playback (`mocp -s`) |
| `XF86AudioMute` | Toggle mute (`pamixer -t`) |
| `XF86AudioLowerVolume` | Volume down 5% (`pamixer -d 5`) |
| `XF86AudioRaiseVolume` | Volume up 5% (`pamixer -i 5`) |

## `lib/Bindings.hs` source reference

```haskell
myKeys :: [(String, X ())]
myKeys = [ ... ]  -- the complete list shown above
```

Note the window-navigation bindings override the XMonad defaults for `M-j`,
`M-k`, `M-l` (defaults use `M-<Down>`, `M-<Up>`, `M-S-<Tab>`/`M-S-<Return>`
for master focus).