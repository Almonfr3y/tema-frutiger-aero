#!/usr/bin/env bash
# Aplica o tema Frutiger Aero. Para voltar ao Mono Teal: ./reverter.sh
set -e
D="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$D/estado-anterior" ~/.local/share/color-schemes ~/.local/share/konsole

# guarda a config atual do Alacritty (só na primeira vez)
[ -f "$D/estado-anterior/alacritty.toml" ] || cp ~/.config/alacritty/alacritty.toml "$D/estado-anterior/"

# instala arquivos
cp "$D/FrutigerAero.colors" ~/.local/share/color-schemes/
cp "$D/FrutigerAero.colorscheme" "$D/FrutigerAero.profile" ~/.local/share/konsole/

# cores, estilo do Plasma (vidro), ícones, decoração de janela
plasma-apply-colorscheme FrutigerAero
plasma-apply-desktoptheme Se7enAeroStyle
kwriteconfig6 --file kdeglobals --group General --key AccentColor --delete
kwriteconfig6 --file kdeglobals --group Icons --key Theme Windows-7
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme __aurorae__svg__Se7enAero

# cursor Aero (Windows 7)
plasma-apply-cursortheme aero-drop

# papel de parede
plasma-apply-wallpaperimage "$D/wallpaper.png"

# terminais
python3 - "$D" <<'PY'
import os,re,sys
p=os.path.expanduser("~/.config/alacritty/alacritty.toml")
s=open(p).read()
cores=open(os.path.join(sys.argv[1],"alacritty-cores.toml")).read().split("\n",1)[1]
s=re.sub(r'\[colors\].*?(?=\[selection\])', cores+"\n", s, flags=re.S)
s=re.sub(r'opacity = [0-9.]+','opacity = 0.88',s)
open(p,"w").write(s)
PY
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile FrutigerAero.profile

dbus-send --session --type=signal /KGlobalSettings org.kde.KGlobalSettings.notifyChange int32:4 int32:0
qdbus6 org.kde.KWin /KWin reconfigure
echo "Frutiger Aero aplicado. Apps abertos podem precisar ser reabertos."
