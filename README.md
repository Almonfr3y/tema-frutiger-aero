# Tema Frutiger Aero para KDE Plasma

Tema no estilo Frutiger Aero (vidro, azul e verde, à la Windows 7) para KDE Plasma 6, com esquema de cores, perfil do Konsole, cores do Alacritty e papel de parede.

![Prévia](preview.png)

## Conteúdo

| Arquivo | Para quê |
| --- | --- |
| `FrutigerAero.colors` | Esquema de cores do Plasma |
| `FrutigerAero.colorscheme`, `FrutigerAero.profile` | Cores e perfil do Konsole |
| `alacritty-cores.toml` | Bloco `[colors]` para o Alacritty |
| `wallpaper.svg`, `wallpaper.png` | Papel de parede |
| `aplicar.sh` | Instala e aplica tudo |
| `reverter.sh` | Volta ao tema anterior (Mono Teal) |

## Requisitos

Plasma 6 com os temas **Se7enAeroStyle** (Plasma e decoração Aurorae), ícones **Windows-7** e cursor **aero-drop** instalados.

## Uso

```bash
./aplicar.sh    # aplica
./reverter.sh   # desfaz
```

O `aplicar.sh` guarda a sua config do Alacritty em `estado-anterior/` antes de alterá-la.
