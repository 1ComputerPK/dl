#!/bin/bash
set -e

# --- Keyboard Layout Settings ---
KBLayoutCh="xfconf-query -c keyboard-layout -p"

# System Default Overrides & Toggles
$KBLayoutCh /use_system_defaults -n -t bool -s false
$KBLayoutCh /Group -n -t string -s "grp:toggle"

# Layouts, Variants & Options (Global)
$KBLayoutCh /XkbLayout -n -t string -s "us,th"
$KBLayoutCh /XkbVariant -n -t string -s ",tis"
$KBLayoutCh /XkbOptions/Group -n -t string -s "grp:toggle"

# Profile: Default Settings
$KBLayoutCh /Default/XkbDisable -n -t bool -s false
$KBLayoutCh /Default/XkbLayout -n -t string -s "us,th"
$KBLayoutCh /Default/XkbVariant -n -t string -s ",tis"
$KBLayoutCh /Default/XkbOptions/Group -n -t string -s "grp:toggle"

# --- Performance & Snappiness Tweaks ---
XfwmCh="xfconf-query -c xfwm4 -p"
$XfwmCh /general/use_compositing -n -t bool -s false
$XfwmCh /general/box_move -n -t bool -s true
$XfwmCh /general/box_resize -n -t bool -s true
$XfwmCh /general/zoom_desktop -n -t bool -s false

# --- XFCE Panel Settings ---
XFconfQuery="xfconf-query -c xfce4-panel -p"

# Panel Layout & Structure
$XFconfQuery /configver -n -t int -s 2
xfconf-query -c xfce4-panel -p /panels -rR 2>/dev/null || true
$XFconfQuery /panels -n -t int -s 1 -a
$XFconfQuery /panels/dark-mode -n -t bool -s true

# Panel 1 Geometry & Look
$XFconfQuery /panels/panel-1/position -n -t string -s "p=8;x=512;y=752"
$XFconfQuery /panels/panel-1/length -n -t uint -s 100
$XFconfQuery /panels/panel-1/position-locked -n -t bool -s true
$XFconfQuery /panels/panel-1/size -n -t uint -s 36
$XFconfQuery /panels/panel-1/background-alpha -n -t uint -s 50
$XFconfQuery /panels/panel-1/mode -n -t uint -s 0
$XFconfQuery /panels/panel-1/enter-opacity -n -t uint -s 100
$XFconfQuery /panels/panel-1/leave-opacity -n -t uint -s 100
$XFconfQuery /panels/panel-1/icon-size -n -t uint -s 0

# Assign plugins 1 through 16 to panel-1
xfconf-query -c xfce4-panel -p /panels/panel-1/plugin-ids -rR 2>/dev/null || true
$XFconfQuery /panels/panel-1/plugin-ids -n \
  -t int -s 1 -t int -s 2 -t int -s 3 -t int -s 4 -t int -s 5 -t int -s 6 -t int -s 7 -t int -s 8 \
  -t int -s 9 -t int -s 10 -t int -s 11 -t int -s 12 -t int -s 13 -t int -s 14 -t int -s 15 -t int -s 16 -a

# Plugin Configurations
$XFconfQuery /plugins/plugin-2 -n -t string -s "whiskermenu"
$XFconfQuery /plugins/plugin-2/button-icon -n -t string -s "/usr/share/pixmaps/MiniOS-white.svg"
$XFconfQuery /plugins/plugin-2/launcher-show-description -n -t bool -s false
$XFconfQuery /plugins/plugin-2/favorites-in-recent -n -t bool -s true
$XFconfQuery /plugins/plugin-2/position-search-alternate -n -t bool -s true
$XFconfQuery /plugins/plugin-2/position-categories-alternate -n -t bool -s true
$XFconfQuery /plugins/plugin-2/show-command-lockscreen -n -t bool -s false
$XFconfQuery /plugins/plugin-2/show-command-profile -n -t bool -s false
$XFconfQuery /plugins/plugin-2/show-command-settings -n -t bool -s true
$XFconfQuery /plugins/plugin-2/show-command-logout -n -t bool -s true
$XFconfQuery /plugins/plugin-2/show-menu-animations -n -t bool -s false
$XFconfQuery /plugins/plugin-2/favorites -n -t string -s "WebBrowser.desktop" -t string -s "FileManager.desktop" -t string -s "TerminalEmulator.desktop" -a

$XFconfQuery /plugins/plugin-3 -n -t string -s "separator"
$XFconfQuery /plugins/plugin-3/style -n -t uint -s 0
$XFconfQuery /plugins/plugin-3/show-labels -n -t bool -s true
$XFconfQuery /plugins/plugin-3/grouping -n -t bool -s false
$XFconfQuery /plugins/plugin-3/include-all-workspaces -n -t bool -s true
$XFconfQuery /plugins/plugin-3/pinned-apps -n -t string -s "WebBrowser.desktop" -t string -s "FileManager.desktop" -t string -s "TerminalEmulator.desktop" -a

# Launchers (Web Browser, File Manager, Terminal)
$XFconfQuery /plugins/plugin-4 -n -t string -s "launcher" && $XFconfQuery /plugins/plugin-4/items -n -t string -s "WebBrowser.desktop" -a
$XFconfQuery /plugins/plugin-5 -n -t string -s "launcher" && $XFconfQuery /plugins/plugin-5/items -n -t string -s "FileManager.desktop" -a
$XFconfQuery /plugins/plugin-6 -n -t string -s "launcher" && $XFconfQuery /plugins/plugin-6/items -n -t string -s "TerminalEmulator.desktop" -a

# Window Tasklist
$XFconfQuery /plugins/plugin-8 -n -t string -s "tasklist"
$XFconfQuery /plugins/plugin-8/show-handle -n -t bool -s false
$XFconfQuery /plugins/plugin-8/flat-buttons -n -t bool -s true
$XFconfQuery /plugins/plugin-8/show-labels -n -t bool -s true
$XFconfQuery /plugins/plugin-8/grouping -n -t bool -s false
$XFconfQuery /plugins/plugin-8/include-all-workspaces -n -t bool -s true
$XFconfQuery /plugins/plugin-8/show-wireframes -n -t bool -s false

# Expanded Separator for layout spacing
$XFconfQuery /plugins/plugin-9 -n -t string -s "separator"
$XFconfQuery /plugins/plugin-9/style -n -t uint -s 0
$XFconfQuery /plugins/plugin-9/expand -n -t bool -s true

# Keyboard Layout (XKB)
$XFconfQuery /plugins/plugin-10 -n -t string -s "xkb"
$XFconfQuery /plugins/plugin-10/display-type -n -t uint -s 2
$XFconfQuery /plugins/plugin-10/display-name -n -t uint -s 1
$XFconfQuery /plugins/plugin-10/group-policy -n -t uint -s 0

# System Tray
$XFconfQuery /plugins/plugin-11 -n -t string -s "systray"
$XFconfQuery /plugins/plugin-11/icon-size -n -t int -s 22
$XFconfQuery /plugins/plugin-11/square-icons -n -t bool -s true
$XFconfQuery /plugins/plugin-11/known-items -n -t string -s "blueman" -t string -s "Free Download Manager" -a

# Audio, Power, Show Desktop
$XFconfQuery /plugins/plugin-12 -n -t string -s "pulseaudio" && $XFconfQuery /plugins/plugin-12/enable-keyboard-shortcuts -n -t bool -s true
$XFconfQuery /plugins/plugin-13 -n -t string -s "power-manager-plugin"
$XFconfQuery /plugins/plugin-15 -n -t string -s "showdesktop"

# Clock
$XFconfQuery /plugins/plugin-14 -n -t string -s "clock"
$XFconfQuery /plugins/plugin-14/digital-format -n -t string -s "%_H:%M"
$XFconfQuery /plugins/plugin-14/digital-time-format -n -t string -s "%T"
$XFconfQuery /plugins/plugin-14/digital-layout -n -t uint -s 1
$XFconfQuery /plugins/plugin-14/timezone -n -t string -s ""
$XFconfQuery /plugins/plugin-14/digital-time-font -n -t string -s "Inter Bold 12"
$XFconfQuery /plugins/plugin-14/digital-date-format -n -t string -s "%d/%m/%Y"

# Batch processing for all standard Separators (1, 7, 16, 17, 18, 19)
for p in 1 7 16 17 18 19; do
  $XFconfQuery /plugins/plugin-$p -n -t string -s "separator"
  $XFconfQuery /plugins/plugin-$p/style -n -t uint -s 0
done

# --- XSettings (Theme, Look & Feel) ---
XSettingsCh="xfconf-query -c xsettings -p"

# Net (Themes)
$XSettingsCh /Net/ThemeName -n -t string -s "ukui-dark"
$XSettingsCh /Net/IconThemeName -n -t string -s "ukui"
$XSettingsCh /Net/IconLighting -n -t bool -s false

# Xft (Fonts Rendering)
$XSettingsCh /Xft/DPI -n -t int -s -1
$XSettingsCh /Xft/Antialias -n -t int -s 1
$XSettingsCh /Xft/Hinting -n -t int -s 1
$XSettingsCh /Xft/HintStyle -n -t string -s "hintfull"
$XSettingsCh /Xft/RGBA -n -t string -s "rgb"

# Gtk (Window System & Typography)
$XSettingsCh /Gtk/FontName -n -t string -s "Liberation Sans 10"
$XSettingsCh /Gtk/MonospaceFontName -n -t string -s "JetBrains Mono 10"
$XSettingsCh /Gtk/CursorThemeName -n -t string -s "dark-sense"
$XSettingsCh /Gtk/CursorThemeSize -n -t int -s 24
$XSettingsCh /Gtk/DecorationLayout -n -t string -s ":minimize,maximize,close"

# Xfce Option
$XSettingsCh /Xfce/SyncThemes -n -t bool -s true
$XSettingsCh /Gtk/EnableAnimations -n -t bool -s false

# --- Apply Changes Instantly ---
xfce4-panel &

echo "XFCE configurations successfully applied!"
