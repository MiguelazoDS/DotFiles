# Startup Hooks

The startup hook is defined in `lib/StartupHooks.hs` and runs once when XMonad
starts. Each command is run with `spawnOnce`, so it only executes a single time
per session.

## What starts at launch

| Command | Purpose |
| ------- | ------- |
| `setWMName "LG3D"` | Declare the `LG3D` WM name so Java apps (e.g. JDownloader) render correctly |
| `stalonetray` | System tray |
| `dropbox` | Dropbox daemon |
| `sleep 20; nm-applet --indicator` | NetworkManager applet (delayed 20 s so the tray is up first) |
| `numlockx on` | Enable Num Lock |
| `nitrogen --restore &` | Restore the wallpaper |
| `setxkbmap es` | Set the Spanish keyboard layout |
| `xsetroot -cursor_name left_ptr` | Set the pointer cursor theme |
| `$HOME/.scripts/mouse_accel` | Apply the user's mouse acceleration profile |
| `nvidia-settings -a "[gpu:0]/GpuPowerMizerMode=1"` | Force the NVIDIA GPU to max performance (`GpuPowerMizerMode=1`) |

## Source

```haskell
myStartupHook :: XMonad.Core.X ()
myStartupHook = do
  setWMName "LG3D"
  spawnOnce "stalonetray"
  spawnOnce "dropbox"
  spawnOnce "sleep 20; nm-applet --indicator"
  spawnOnce "numlockx on"
  spawnOnce "nitrogen --restore &"
  spawnOnce "setxkbmap es"
  spawnOnce "xsetroot -cursor_name left_ptr"
  spawnOnce "$HOME/.scripts/mouse_accel"
  spawnOnce "nvidia-settings -a \"[gpu:0]/GpuPowerMizerMode=1\""
```

## Notes

- **`setWMName "LG3D"`** is required for Java Swing/AWT applications under
  reparenting window managers; without it Java windows may fail to show.
- **`nvidia-settings`** disables the GPU's dynamic power management so it runs
  at full clock; useful for gaming/video but increases power draw.
- The 20-second delay on `nm-applet` gives the tray (stalonetray) time to
  appear so the applet's icon is not dropped.