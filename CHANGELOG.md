# Changelog

All notable changes to **kiro-dusk** are documented here. Dates are `YYYY.MM.DD`, newest first.

## 2026.12.23

### What Changed
- **The volume icon in the tray is now pasystray; volctl and snixembed are gone.** volctl 1.x could only show its icon
  through snixembed, and snixembed crashed after some hours, which took the icon away until the next login.
  Scroll on the icon changes the volume, a right click opens the menu. An existing home folder keeps its old start
  lines: refresh the config with `skell` to get the new icon.
- **The volume icon is readable on a light bar.** It was always white, so it nearly disappeared with a light theme. It is
  dark on a light bar now and still white on a dark one.

### Technical Details
- The start block waits up to 10 s until PipeWire's default sink is in the sink list. pasystray never repaints its
  icon when it only learns the default sink later, so starting too early left its blue "not connected" logo.
- `run pasystray -S` keeps its own line, so the Startup apps page of the TWM tool Premium can switch it on and off.
- kiro-system-files hides the XDG autostart entry pasystray ships (second icon in XFCE, early start in leftwm).
- The package now depends on `pasystray` and `libpulse` (`pactl`).
- The tray announces white as its icon colour (`_NET_SYSTEM_TRAY_COLORS`), as ohmychadwm does: GTK draws symbolic
  icons black without it.
- `_NET_SYSTEM_TRAY_COLORS` is dark (`#222222`) when the tray background's luminance is above 55 %, else white. `draw_systray()` announces the colour again when the background of the tray's scheme changes, so `SchemeWsSel` decides.
  A pasystray that keeps running while the theme changes repaints at the next volume change.

### Files Modified
- `etc/skel/.config/dusk/scripts/run.sh`
- `etc/skel/.config/dusk/keybindings.txt`
- `dusk-src/lib/bar_systray.c`
- `dusk-src/lib/bar_systray.h`

## 2026.12.21

### What Changed
- **Eight keys from ohmychadwm's scheme:** Super+Ctrl+Space (Variety wallpaper selector), Super+Shift+D (run a
  command, rofi), Alt+R (rofi-theme-selector), Super+P (compositor on / off), Ctrl+Alt+Return (terminal),
  Ctrl+Alt+, (mintstick), Alt+Volume Up / Down (1% steps). All eight were free in dusk.cfg; Super+E/R/W stay
  Dusk's scratchpads.
- **The keybindings sheet lists every key** (Erik: "Dusk's keys sheet is thin. that worries me"): it promised
  nothing that was not bound, but left out about 20 real ones: mark floating / hidden windows, focus hidden windows,
  the other layout-axis rotations, adjacent workspace including empty ones, move a window to the adjacent workspace,
  move all windows from or swap with workspace 1..9, window opacity, Ctrl+Alt+Tab. Super+Tab is next and
  Super+Shift+Tab previous (the sheet had them the other way round).
- **Super+Ctrl+L opens archlinux-betterlockscreen, as on ohmychadwm** (Erik: follow ohmychadwm). It ran
  `betterlockscreen -l`; the unused `lockcmd` is gone. The sheet names both Super+Ctrl+L and Ctrl+Alt+R
  archlinux-betterlockscreen.

### Technical Details
- New commands `volup1cmd`, `voldown1cmd` (wpctl, like the 5% keys), `runcmd` (`rofi -show run`: kiro-dusk does not
  depend on dmenu, ohmychadwm's Super+Shift+D runs dmenu_run), `rofithemecmd`, `varietyselector`, `compositorcmd`
  (`pkill -x fastcompmgr || exec fastcompmgr -c -C`, the flags run.sh starts it with). dusk.cfg parses with
  libconfig's `config_read_file`. Each chord checked free across all list-form entries first.

### Files Modified
- `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Added in the same syntax as the existing `kiro-keybindings` (Super+Ctrl+S) binding, directly after it; no existing Super+Ctrl+Shift+G binding was present. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`

## 2026.12.19

### What Changed
- **The screenshot, app-finder and task-manager keys every Kiro TWM has now work on dusk too:** Print (full
  screenshot to Pictures), Ctrl+Print (xfce4-screenshooter), Ctrl+Shift+Print (gnome-screenshot), Ctrl+Super+Print
  (flameshot), Alt+F2 (xfce4-appfinder) and Ctrl+Shift+Escape (xfce4-taskmanager). dusk had only Super+Shift+S,
  so these keys did nothing; found before the KiroTux dusk test round. `keybindings.txt` lists them.
  The same change is in the twin kiro-dusk-nemesis.
- **dusk itself updated to upstream bakkeby/dusk 904830f (2026-12-04)**, from 4775b91 (2026-04-29): nine upstream
  bug fixes, among them a memory leak, a guard against malformed window-resize events, the title redrawn on the right
  monitor, and a scratchpad brought to the current workspace instead of switching view on focus.
  The same change is in the twin kiro-dusk-nemesis.
- **Esc closes flameshot again.** dusk never gave flameshot's capture overlay keyboard focus, so after Super+Shift+S
  or Ctrl+Super+Print the screen stayed frozen: Esc, Enter and Ctrl+C did nothing (found in the KiroTux dusk test
  round, also with the older dusk, so not from the upstream update). Both keys now run `kiro-dusk-flameshot`, which
  starts the capture and gives its overlay the focus.
- **No dark line across the screen with a dock look.** The compositor now runs as `fastcompmgr -c -C` (no shadows
  on docks), so Plank's tall window no longer draws a shadow band across the wallpaper and windows (same fix as
  bspwm and qtile; seen on all four test systems).
- **The bar comes back within 2 seconds after Super+Shift+R and at login.** dusk draws its bar only on a status update,
  and `dusk-status.sh` sent one every 30 s, so after a restart the clock (on riker all three bars) stayed blank for up
  to 30 s. It now updates every 2 s (found on all four test systems of the KiroTux dusk respin).
- The live-installer comment in `run.sh` no longer names `calamares_polkit`: the installer's clean-up
  (`sed "/Live ISO only/,/calamares_polkit/d"`) stopped at that comment line and left the live-only start line on
  installed systems (harmless, it only runs on the live ISO).
  The same changes are in the twin kiro-dusk-nemesis.
- **The keybindings sheet lists the three scratchpads** (Super + W, E and R, plus Super + Ctrl and Super + Ctrl + Shift to
  make or unmake one), so they show in the Super + Ctrl + S list. Text only, no build of its own: it rides along with
  the next kiro-dusk build.

### Technical Details
- Status loop `sleep 30` → `sleep 2`: one `xsetroot` every 2 s. On picard (three Super+Shift+R restarts, the bar's
  status corner sampled every 0.5 s) the clock was back within 0.5-2 s each time, before up to ~30 s. The installer's
  sed run on a copy of the new `run.sh` removes the whole live block (0 lines left).
- dusk-src update: a three-way `git merge-file` of our copy onto upstream HEAD (base 4775b91), no conflicts. Kiro's
  three patches stay: `USE_KEYCODES = 1` (AZERTY digits), skip keycode-0 keys in `grabkeys` (XGrabKey would read 0 as
  AnyKey) and the "could not look up keycode" warning test. Compiled in a scratch copy: same 13 `-Woverflow` warnings
  from `config.def.h` as before the update; the Xvfb key test passes with the new binary. Upstream clone:
  `~/Projects/dusk`.
- `usr/bin/kiro-dusk-flameshot` (in `/usr/bin` so a package update reaches every user; `screenshotcmd` in `dusk.cfg`
  calls it): `flameshot gui &`, then up to 5 s waiting for a visible flameshot window wider than 400 px (the tray icon
  is small; one overlay per screen is possible; windows left from earlier captures are skipped) and
  `xdotool windowfocus` on it, kept while the overlay is open (every 0.2 s, at most 10 minutes).
  `windowactivate` does not work: dusk ignores `_NET_ACTIVE_WINDOW` for the overlay. A single focus was not enough:
  on every second capture dusk takes focus back about 2 s in (the 26.12-08 package had that version; on picard
  Ctrl+Super+Print after a Super+Shift+S stuck 3/3). With the kept focus: 12/12 captures closed with Esc on picard,
  both keys alternating and repeated, focus first put on dusk's own window as after login; no helper left running.
  Needs `xdotool` (new depends in both recipes).
- `-C` checked live on the Q VM, the BIOS VM and picard: the band was gone after restarting fastcompmgr with it.
- Same commands as chadwm's sxhkdrc, as named `commands` entries in `dusk.cfg` plus six `keybindings` lines.
  scrot's `-e` treats `$` as its own escape, so the shell substitution is written `$$(xdg-user-dir PICTURES)`;
  a single `$` gave "syntax error near unexpected token `('".
- Tested in a throwaway Xvfb session with this `dusk.cfg` and xdotool: each key started its command and Print
  left the shot in Pictures. Reaches new users and `skell` runs; an existing user's `~/.config/dusk/dusk.cfg` keeps
  the old keys.

### Files Modified
- `usr/bin/kiro-dusk-flameshot` (new), `etc/skel/.config/dusk/scripts/run.sh`, `etc/skel/.config/dusk/scripts/dusk-status.sh`, `dusk-src/dusk.c`, `dusk-src/lib/yajl_dumps.c`, `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`, `CHANGELOG.md`

## 2026.12.13

### What Changed
- **The status loop (`dusk-status.sh`) no longer keeps running after logout.** Its loop never noticed that the X session had ended, so
  one from an ended session was still running an hour later (seen on the kiro-awesome VM). It now stops on its
  first update after X is gone.
  Kept in step with production kiro-dusk (same change, same day).

### Technical Details
- `xsetroot -name ... || exit 0`: xsetroot fails ("unable to open display") once X is gone, so that failure ends
  the loop. Simpler than an `xprop -root -spy` wrapper and covers every way a session ends. Tested with a
  throwaway Xvfb: running while X is up, gone one tick after X is killed. Reaches new users and `skell` runs (skel
  file); an existing user's copy in `~/.config` keeps the old loop.

### Files Modified
- `etc/skel/.config/dusk/scripts/dusk-status.sh`

## 2026.12.10

### What Changed
- **Ctrl+Alt+H opens the Kiro TWM Tweak Tool** (resolution, wallpaper, and dusk's colour theme, gaps and
  border). New `twmtweak` command in `dusk.cfg`, bind next to the other tweak tools; `keybindings.txt` lists it.
  The same change is in the production package kiro-dusk.
- **The installer starts by itself on the live ISO.** A dusk-only ISO built with KIB has no XFCE to launch
  Calamares, so the live session had nothing to install with. The session now starts it, the same way ohmychadwm
  and kiro-chadwm do.
  Kept in step with production kiro-dusk (same change, same day).

### Technical Details
- Ctrl+Alt+H was free in `dusk.cfg`. Users who already have `~/.config/dusk` keep their own file (skel is copied
  once), so they add the two lines themselves or start the tool from the menu.
- Right after the polkit agent: `[ -d /run/archiso/bootmnt ] && ! pgrep -x calamares >/dev/null && calamares_polkit -d -style kvantum`.
  The bootmnt folder exists only in the live session, so on an installed system the line does nothing; nothing has
  to remove it after the install. After the polkit agent, because `calamares_polkit` asks for the password through
  pkexec. The `pgrep` guard keeps a reload of the autostart from opening a second installer.
- Existing users keep their own config (skel is copied once): only new users and fresh installs get the line.

### Files Modified
- `etc/skel/.config/dusk/scripts/run.sh`
- `etc/skel/.config/dusk/dusk.cfg`
- `etc/skel/.config/dusk/keybindings.txt`

## 2026.12.06

### What Changed
- **Variety keys** (Erik: Variety has to work on every desktop). dusk bound no Variety key at all: Alt+N/Right next, Alt+P/Left previous, Alt+F favorite, Alt+T trash, Alt+Up toggle pause, Alt+Down resume, the ohmychadwm set. keybindings.txt gets §6b. Found by the desktop test (its wallpaper check skipped dusk).
- **super+1..9 work on AZERTY.** On a Belgian or French layout the number row gives `&é"'(-è_çà` without shift, so
  dusk never saw "1".."9" and super+1..9 did nothing (riker and picard desktop tests, be layout; us worked).
  dusk now binds keys by key position, which works on every layout.
- **Volume and mic keys work.** dusk.cfg bound no media keys and dusk starts no sxhkd, so the volume, mute and mic
  keys did nothing. They now run `wpctl` (PipeWire's own tool, part of wireplumber: no extra package), 5% steps,
  capped at 100%. keybindings.txt §6 lists them.

### Technical Details
- dusk.cfg: six `variety*` commands next to `logoutsettings` and eight plain-`Alt` spawn keys after the Ctrl+Alt block (plain Alt was unused). One key per line: dusk's array form is only proven for int arguments. A cold `variety -n` starts Variety itself; `set_wallpaper_kiro` sets the picture with feh.
- `dusk-src/config.mk`: `USE_KEYCODES = 1`. dusk looks up each configured keysym once (`XKeysymToKeycode`) and
  matches the keycode; "2" is on the shifted level of the AZERTY key, so the lookup finds the number-row key.
- Two upstream bugs in that never-built keycode path, fixed:
  - `grabkeys()` had no braces around the `for` body, so only the last binding was grabbed;
  - `lib/conf.c` warned before the lookup (never fired), and a key the layout lacks got keycode 0, which
    `XGrabKey` reads as AnyKey. Now: lookup, then warn; `grabkeys()` skips keycode 0.
- All 66 keys in dusk.cfg exist on both be and us (checked with `xkbcli compile-keymap`).

### Files Modified
- `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`
- `dusk-src/config.mk`, `dusk-src/dusk.c`, `dusk-src/lib/conf.c`
- `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`

## 2026.12.04

### What Changed
- Login screen: the session is now called "Kiro Dusk" (was "dusk"), so every Kiro tiling WM reads "Kiro <Name>"
  with one capitalisation rule in the SDDM list.

### Technical Details
- `usr/share/xsessions/dusk.desktop`: only the `Name=` line changed; the file name stays,
  so SDDM's remembered last session still matches.

### Files Modified
- `usr/share/xsessions/dusk.desktop`

## 2026.12.03

### What Changed
- New testing twin `kiro-dusk-nemesis` (opt-in, not on any ISO), cloned with full history from
  production `094498c`. First change: a user without the edition's config (made before it was installed, or a
  deleted folder) gets it at login (the launcher already did this inline; it now uses the shared helper).

### Technical Details
- `usr/bin/exec-dusk`: the inline "no folder → copy from skel" block is replaced by `kiro-seed-config .config/dusk`
  (kiro-system-files), with the old copy kept as the fallback when the helper is missing (plain Arch through ATT).

### Files Modified
- `usr/bin/exec-dusk`
- `CLAUDE.md`, `README.md`, `CHANGELOG.md`

## 2026.11.20

### What Changed
- **The volume icon is back in the tray.** volctl 1.x (the GTK4 rewrite) only offers a StatusNotifierItem icon,
  which the XEmbed systray of dusk cannot show, so volctl ran without any visible icon. The session now starts
  `snixembed`, which turns StatusNotifierItem icons into XEmbed tray icons.

### Technical Details
- `run.sh`: `snixembed --fork` runs before `volctl`, only when it is installed and not already
  running. `--fork` returns once it owns the watcher name, so volctl finds it when it starts.
- The package PKGBUILD lists `snixembed` as an optional dependency; ATT and the ISO install it with this session.
- Existing users keep their old `~/.config` copy until kiro-skell or a manual copy updates it.

### Files Modified
- `etc/skel/.config/dusk/scripts/run.sh`
- `CHANGELOG.md`

## 2026.10.22

### Power menu key calls kiro-powermenu

**What Changed.** Super+Shift+X now runs `kiro-powermenu` instead of the old name `edu-powermenu`, and the keybindings cheatsheet says so. The package now depends on `kiro-powermenu`, so the menu is always installed with this desktop.

**Technical Details.** Plain rename of the command. `kiro-powermenu` still ships `edu-powermenu` as a second command, so configs users already have in `~/.config` keep working.

**Files Modified.** `etc/skel/.config/dusk/keybindings.txt`, `etc/skel/.config/dusk/dusk.cfg`

## 2026.10.01

### archlinux-logout-gtk4 is now archlinux-logout

**What Changed.** The logout app's package and repo names carried a GTK version suffix that says nothing to users. Everything it installs was already named `archlinux-logout`, so only the package name and the references to it change.

**Technical Details.** Doc pointer only. The recipe dependency changed in KIRO-PKG-BUILD-APPS.

**Files Modified.**
- `CLAUDE.md`

## 2026.09.27

### What Changed
- Reworded the `keybindings.txt` header: dropped "DO NOT EDIT BY HAND" and the generator name, added a line telling users it lists the default bindings and they can edit it to match their own. A user changed a binding, expected the file to update itself, and went looking for a generator that isn't part of Kiro.

### Technical Details
- `Generated:` now carries only the date, so the kiro-keybindings HTML/PDF footer (which prints everything after `Generated:`) shows a clean date. The new line is a `#` comment, which both kiro-keybindings parsers skip. Bindings unchanged.

### Files Modified
- `etc/skel/.config/dusk/keybindings.txt`

## 2026.07.18

### What Changed
- Added application-launch keybindings to `dusk.cfg`, porting ohmychadwm's launcher set so dusk has the same app-launch muscle memory as the other Kiro editions. Previously dusk only launched alacritty, rofi and the Kiro system binds.

### Technical Details
- dusk's `spawn` resolves its argument to a **named command** (confirmed via `parse_void_reference` in `dusk-src/lib/conf.c` — a raw command string is not usable as an execv argv), so each launcher was added twice: as an entry in the `commands` list and as a `spawn` keybinding referencing it by name.
- New Super+Function-key launchers (`Super+F1..F10`): vivaldi-stable, code, inkscape, gimp, meld, vlc, virtualbox, thunar, virt-manager, spotify; `Super+F11/F12` → rofi; `Super+t` → terminal.
- New `Ctrl+Alt` row: f=firefox, b=brave, c/g=chromium, v=vivaldi, o=opera, d=obs, e=archlinux-tweak-tool, a/q=alacritty-tweak-tool, s=fish-tweak-tool, z/w=fastfetch-tweak-tool, i=kiro-iso-builder, p=pamac-manager, m=mintstick, u=pavucontrol, r=archlinux-betterlockscreen, l=archlinux-logout --settings, t=terminal. Plus `Super+Shift+x` → edu-powermenu and `Super+Shift+Escape` → xkill.
- **`Super+Shift+Return` rebound to thunar** (file-manager parity with ohmychadwm), overriding dusk's default rio-draw terminal on that combo.
- **Close/restart binds adjusted:** `Super+Shift+q` now closes the focused window (killclient alias of `Super+q`); restart dusk moved from `Super+Shift+q` to `Super+Shift+r`. `Super+Ctrl+Alt+q` still quits the session.
- Conflicts with dusk's window-manager binds routed around: `Super+v` (group) kept — pavucontrol lives on `Ctrl+Alt+u`; `Super+e` (scratchpad) kept — code lives on `Super+F2`.
- Config validated with the libconfig parser (`config_read_file`) — parses cleanly. `keybindings.txt` cheatsheet regenerated to match.

### Files Modified
- `etc/skel/.config/dusk/dusk.cfg`, `etc/skel/.config/dusk/keybindings.txt`

## 2026.07.17

### What Changed
- Initial config package for the **dusk** edition of Kiro — the first X11 tiling-WM edition minted through `/kiro-create-x11-twm`.

### Technical Details
- Vendored dusk source at `dusk-src/` (source only — no `.git`, object files, compiled binaries or generated `config.h`); compiled at package-build time to `/usr/bin/dusk` + `/usr/bin/duskc`.
- Kiro identity carried entirely in the **runtime `dusk.cfg`** (dusk is libconfig-configured, not recompiled): terminal → alacritty, launcher → rofi, JetBrainsMono Nerd Font, and Kiro binds — `Super+Ctrl+S` (keybindings cheatsheet), `Super+X` / `Ctrl+Alt+K` (archlinux-logout), `Super+Ctrl+L` (lock), `Super+Shift+S` (screenshot). Config kept otherwise stock (workspaces model) and validated with the libconfig parser.
- Session scaffold modelled on ohmychadwm: `exec-dusk` seeds `~/.config/dusk` on first login and hands off to `scripts/run.sh` (AUTOSTART_TEMPLATE-conformant: tray applets, fastcompmgr, feh wallpaper, `dusk-status.sh` bar feeder, crash-guarded WM loop). Loop uses dusk's exit convention (0 = clean quit/logout, non-zero = crash) — the opposite of dwm's — so it does not respawn on logout.
- Bar/window-border colours themed to the **Kiro palette**: navy base (`#0F172A`), Kiro blue (`#0195F7`) for focused title + selected workspace + focused window border, deep blue (`#0245B7`) for scratchpads, Kiro green (`#2FC328`) for marked windows, red (`#E0483D`) for urgent; inactive/hidden dimmed. Replaces dusk's default maroon scheme.

### Files Modified
- `dusk-src/` (vendored source), `etc/skel/.config/dusk/{dusk.cfg,scripts/run.sh,scripts/dusk-status.sh,bg/kiro.jpg}`, `usr/bin/exec-dusk`, `usr/share/xsessions/dusk.desktop`, scaffold (`README.md`, `CLAUDE.md`, `up.sh`, `setup.sh`, `LICENSE`, `.gitignore`, `kiro.jpg`).
