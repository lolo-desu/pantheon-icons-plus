#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

THEME_NAME="elementary-pantheon-milo"
ICON_SRC="$SCRIPT_DIR/icons/$THEME_NAME"
ICON_DST="$XDG_DATA_HOME/icons/$THEME_NAME"

FCITX_SRC_DIR="$SCRIPT_DIR/fcitx5-themes"
FCITX_DST_DIR="$XDG_DATA_HOME/fcitx5/themes"

INSTALL_ICONS=1
INSTALL_FCITX5=1
APPLY_GSETTINGS=1
PATCH_WECHAT=1

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

User-level installer for pantheon-icons-plus (icons + Fcitx5 light/dark themes).

Options:
  --no-icons          Skip installing the icon theme
  --no-fcitx5         Skip installing Fcitx5 light/dark themes
  --no-gsettings      Skip applying the icon theme via gsettings
  --no-wechat-patch   Skip patching ~/.local/share/applications/wechat.desktop
  -h, --help          Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --no-icons)        INSTALL_ICONS=0 ;;
    --no-fcitx5)       INSTALL_FCITX5=0 ;;
    --no-gsettings)    APPLY_GSETTINGS=0 ;;
    --no-wechat-patch) PATCH_WECHAT=0 ;;
    -h|--help)         usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [[ "$INSTALL_ICONS" -eq 1 ]]; then
  echo "[1/4] Installing icon theme -> $ICON_DST"
  mkdir -p "$XDG_DATA_HOME/icons"
  rm -rf "$ICON_DST"
  cp -a "$ICON_SRC" "$ICON_DST"

  if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    echo "      Updating GTK icon cache..."
    gtk-update-icon-cache -f -t "$ICON_DST"
  else
    echo "      Warning: gtk-update-icon-cache not found; skipping cache update."
  fi
fi

if [[ "$PATCH_WECHAT" -eq 1 ]]; then
  WECHAT_SYS="/usr/share/applications/wechat.desktop"
  WECHAT_USER="$XDG_DATA_HOME/applications/wechat.desktop"
  if [[ -f "$WECHAT_USER" ]] || [[ -f "$WECHAT_SYS" ]]; then
    echo "[2/4] Patching WeChat desktop entry -> Icon=wechat ($WECHAT_USER)"
    mkdir -p "$XDG_DATA_HOME/applications"
    if [[ ! -f "$WECHAT_USER" ]]; then
      cp "$WECHAT_SYS" "$WECHAT_USER"
    fi
    if grep -q '^Icon=' "$WECHAT_USER"; then
      sed -i 's|^Icon=.*|Icon=wechat|' "$WECHAT_USER"
    else
      printf '\nIcon=wechat\n' >> "$WECHAT_USER"
    fi
    if command -v update-desktop-database >/dev/null 2>&1; then
      update-desktop-database "$XDG_DATA_HOME/applications" || true
    fi
  else
    echo "[2/4] WeChat desktop entry not found; skipping patch."
  fi
fi

if [[ "$INSTALL_FCITX5" -eq 1 ]]; then
  echo "[3/4] Installing Fcitx5 themes -> $FCITX_DST_DIR"
  mkdir -p "$FCITX_DST_DIR"
  for theme in elementary-pantheon elementary-pantheon-dark; do
    rm -rf "$FCITX_DST_DIR/$theme"
    cp -a "$FCITX_SRC_DIR/$theme" "$FCITX_DST_DIR/$theme"
  done
fi

if [[ "$APPLY_GSETTINGS" -eq 1 ]] && [[ "$INSTALL_ICONS" -eq 1 ]]; then
  if command -v gsettings >/dev/null 2>&1; then
    echo "[4/4] Applying icon theme via gsettings -> '$THEME_NAME'"
    gsettings set org.gnome.desktop.interface icon-theme "$THEME_NAME"
  else
    echo "[4/4] Warning: gsettings not found; please select '$THEME_NAME' manually."
  fi
fi

echo
echo "Done! Installation complete."
if [[ "$INSTALL_FCITX5" -eq 1 ]]; then
  echo "Tip: Select 'Elementary Pantheon Light' or 'Elementary Pantheon Dark' in"
  echo "     fcitx5-configtool -> Addons -> Classic User Interface -> Theme."
fi
