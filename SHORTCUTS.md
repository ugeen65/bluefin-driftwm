# driftwm shortcuts

**English** · [Italiano](SCORCIATOIE.md) · [Back to the README](README.md#english)

The screen is a window onto an endless canvas: you move around and zoom. **If you get lost, press Super+W** to see every window.

## Programs and windows

| Keys | Action |
|---|---|
| **Super+Enter** | terminal |
| **Super+D** | application menu |
| **Super+K** | show the shortcuts; type to search |
| **Super+Q** | close window |
| **Alt+Tab** | next window |
| **Alt+Shift+Tab** | previous window |
| **Super+C** | center window |
| **Super+M** | fit window to screen |
| **Super+F** | full screen |
| **Super+T** | pin window to screen |
| **Super+Shift+arrows** | move window |
| **Super+Alt+arrows** | send window to another monitor |
| **Super+Ctrl+Shift+Q** | quit and go back to login |

## Moving across the canvas

| Keys | Action |
|---|---|
| **Super+arrows** | go to nearest window |
| **Super+Ctrl+arrows** | move across the canvas |
| **Super+A** | go to the starting point and back |
| **Super+Shift+1…4** | save position |
| **Super+1…4** | go to saved position |

## Zoom

| Keys | Action |
|---|---|
| **Super+W** | show all windows |
| **Super+Z or Super+0** | normal zoom |
| **Super+=** | zoom in |
| **Super+-** | zoom out |

## Panel and settings

| Keys | Action |
|---|---|
| **Super+S** | control center: network, VPN, audio, battery |
| **Super+O** | focus options: follow the mouse, border, dimming |
| **Super+I** | GNOME Settings |
| **Super+L** | lock the screen (new, still being tested) |

When locked, the screen is plain black: type your password and press Enter. If it does not accept it, unlock from another PC over SSH with `pkill -USR1 swaylock`.

## Screenshots

| Keys | Action |
|---|---|
| **Print** | drag to select an area, or click for the whole screen; Esc cancels |
| **Shift+Print** | whole screen |
| **Alt+Print** | active window |

They are saved in `Schermate`, inside your pictures folder, and copied to the clipboard.

## Mouse

| Keys | Action |
|---|---|
| **Alt+left drag** | move window |
| **Alt+right drag** | resize window |
| **Alt+middle click** | fit window to screen |
| **Super+middle click** | full screen |
| **Drag the background** | move across the canvas |
| **Super+left drag** | move across the canvas, even over windows |
| **Wheel on the background** | zoom |
| **Super+wheel** | zoom anywhere |

## Touchpad

| Keys | Action |
|---|---|
| **2-finger swipe on the background** | move across the canvas |
| **2-finger pinch on the background** | zoom |
| **3-finger swipe** | move across the canvas |
| **3-finger pinch** | zoom |
| **Alt+3-finger swipe** | resize window |
| **4-finger swipe** | go to nearest window |
| **4-finger pinch in** | show all windows |
| **4-finger pinch out** | go to the starting point and back |
| **4-finger hold** | center window |

## Terminal commands

| Command | Action |
|---|---|
| `driftwm-background` | choose the background color |
| `driftwm-options` | focus options, same as Super+O |
| `driftwm-keys` | shortcut list, same as Super+K |
| `driftwm-setup` | add missing settings, after a backup |
| `driftwm --check-config` | check the configuration file |
| `ujust update` | update the system |

## Configuration

You can change the keys in `~/.config/driftwm/config.toml`. A full example is in `/etc/driftwm/config.reference.toml`.
