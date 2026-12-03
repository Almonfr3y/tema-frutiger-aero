#!/usr/bin/env bash
# Volta para o tema Mono Teal (escuro minimalista).
set -e
D="$(cd "$(dirname "$0")" && pwd)"
plasma-apply-colorscheme MonoTeal
plasma-apply-desktoptheme default
kwriteconfig6 --file kdeglobals --group Icons --key Theme breeze-dark
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Breeze
plasma-apply-cursortheme breeze_cursors
plasma-apply-wallpaperimage ~/.local/share/wallpapers/mono-teal.svg
[ -f "$D/estado-anterior/alacritty.toml" ] && cp "$D/estado-anterior/alacritty.toml" ~/.config/alacritty/alacritty.toml
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile MonoTeal.profile
dbus-send --session --type=signal /KGlobalSettings org.kde.KGlobalSettings.notifyChange int32:4 int32:0
qdbus6 org.kde.KWin /KWin reconfigure
echo "Mono Teal restaurado."
