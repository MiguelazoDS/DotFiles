# Development

This section covers the build, reload, and bootstrap scripts that ship with
the configuration.

## Toolchain

| Tool | Version |
| ---- | ------- |
| GHC | 9.4.8 |
| cabal | 3.10.3.0 |
| HLS | 2.9.0.1 |
| Platform | Arch Linux (via ghcup) |
| mdbook | 0.5.4 (for this documentation) |

## `./build`

```sh
cabal build
```

Builds the whole multi-package project. Requires the toolchain from
`setup_env` to already be installed.

## `./recompile`

Rebuilds from source and hot-restarts XMonad, then refreshes the tray apps:

```sh
xmonad --recompile && xmonad --restart
pkill stalonetray
pkill nm-applet
stalonetray& disown; nm-applet --indicator & disown
```

Bound to `M-S-r`. The tray and NetworkManager applet are restarted so their
icons come back after the restart.

## `./setup_env`

One-time bootstrap script (idempotent-ish; see `clean_env` for the reverse).
Runs in this order:

1. **`clone_repositories`** — clones upstream sources:
   - `https://github.com/xmonad/xmonad`
   - `https://github.com/xmonad/xmonad-contrib`
   - `https://codeberg.org/xmobar/xmobar.git`, then checks out tag **0.50**.
2. **`setup_ghcup`** — installs `ghcup-hs-bin` via `yay` if missing, then
   `ghcup install ghc 9.4.8`, `cabal 3.10.3.0`, `hls 2.9.0.1`.
3. **`copy_ghc_executables`** — symlinks the ghcup GHC binaries into
   `/usr/bin/` (`ghc`, `ghci`, `ghc-pkg`, `hsc2hs`).
4. **`create_project_file`** — writes `cabal.project`:
   `packages: ./*.cabal xmonad/xmonad.cabal xmonad-contrib/xmonad-contrib.cabal xmobar/xmobar.cabal`
5. **`create_cabal_file`** — writes `xmonad-config.cabal` with `main-is:
   xmonad.hs`, `hs-source-dirs: . lib`, the 7 lib modules under
   `other-modules`, and `-Wall`.
6. **`install_xmonad_xmobar`** — `cabal update`, then installs xmonad and the
   libs into the config's package env, then installs xmobar into
   `~/.config/xmobar` with flags
   `with_xpm with_xrender -with_weather -with_rtsopts`.
7. **`copy_xmonad_executables`** — copies `xmonad` and `xmobar` from
   `~/.local/bin/` into `/usr/bin/`.
8. **`create_build_file`** — writes the `build` wrapper.
9. **`recompile`** — ensures `~/.cache/xmonad`, runs
   `/usr/bin/xmonad --recompile`, symlinks the freshly built
   `xmonad-config` binary into `~/.cache/xmonad/xmonad-x86_64-linux`, then
   restarts.
10. **`add_hie_file`** — writes `hie.yaml` pointing the HLS cradle at the
    `xmonad-config:exe:xmonad-config` component.
11. **`create_desktop_file`** — installs an XMonad entry into
    `/usr/share/xsessions/xmonad.desktop` so it appears in the display manager
    session list.

## `./clean_env`

Removes all traces of the setup:

- `cabal clean` (if cabal exists).
- Removes GHC 9.4.8, cabal 3.10.3.0, and HLS 2.9.0.1 from ghcup.
- Deletes `/usr/share/xsessions/xmonad.desktop`, `/usr/bin/ghc*`,
  `/usr/bin/hsc2hs`, `/usr/bin/xmonad`, `/usr/bin/xmobar`.
- Deletes the generated project files (`.ghc*`, `*.cabal`, `build`,
  `cabal.project`, `hie.yaml`, `dist-newstyle/`) and the vendored repos
  (`xmobar`, `xmonad-contrib`, `xmonad`).
- Removes `~/.local/bin/xmo*`, `~/.cache/cabal`, `~/.cache/xmonad`,
  `~/.config/cabal`, `~/.local/share/xmonad`, `~/.local/state/cabal`,
  `~/.config/ghc`, and `~/.ghcup` itself.

## Project files

- **`cabal.project`** — single line referencing all four packages.
- **`xmonad-config.cabal`** — the config's own cabal file (declares the
  executable and its modules).
- **`hie.yaml`** — HLS cradle for language-server-based editing.
- **`GREETD_SETUP.md`** — notes on greeting/greetd display manager setup
  (reference material only).
- **`.ghc.environment.x86_64-linux-9.4.8`** — package environment created by
  `cabal install --package-env`.

## Editing workflow

- Make a change in `lib/*.hs` or `xmonad.hs`.
- Run `./recompile` (or press `M-S-r`) to rebuild and restart.
- The bar (`xmobarrc.hs`) and scripts (`xmobar_scripts/`) are read live —
  xmobar restarts when XMonad restarts.

## Building this documentation

```sh
mdbook build docs     # renders to docs/book/
mdbook serve docs     # local preview at http://localhost:3000
```