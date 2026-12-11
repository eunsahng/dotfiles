#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$HOME/dotfiles"
BASE_DIR="$HOME/.yazi-plugins"
DEST_DIR="$DOTFILES_DIR/yazi/.config/yazi/plugins"

OFFICIAL_REPO="https://github.com"
OFFICIAL_DIR="$BASE_DIR/plugins"

FASTER_PIPER_REPO="https://github.com"
FASTER_PIPER_DIR="$BASE_DIR/faster-piper.yazi"

# TTY에서도 깨지지 않는 순수 ASCII 아트 배너 출력
cat << 'EOF'
__   __        _   ____  _             _
\ \ / /_ _ ___(_) |  _ \| |_   _  __ _(_)_ __  ___
 \ V / _` |_  / | | |_) | | | | |/ _` | | '_ \/ __|
  | | (_| |/ /| | |  __/| | |_| | (_| | | | | \__ \
  |_|\__,_/___|_| |_|   |_|\__,_|\__, |_|_| |_|___/
                                 |___/
EOF
echo "--------------------------------------------------"

mkdir -p "$BASE_DIR" "$DEST_DIR"

# 1. 공식 모노레포 (yazi-rs/plugins) clone 또는 pull
if [[ ! -d "$OFFICIAL_DIR/.git" ]]; then
  echo "[INFO] Cloning yazi-rs/plugins..."
  git clone "$OFFICIAL_REPO" "$OFFICIAL_DIR"
else
  echo "[INFO] Updating yazi-rs/plugins..."
  git -C "$OFFICIAL_DIR" pull --ff-only
fi

# 2. faster-piper.yazi 단일 저장소 clone 또는 pull
if [[ ! -d "$FASTER_PIPER_DIR/.git" ]]; then
  echo "[INFO] Cloning alberti42/faster-piper.yazi..."
  git clone "$FASTER_PIPER_REPO" "$FASTER_PIPER_DIR"
else
  echo "[INFO] Updating alberti42/faster-piper.yazi..."
  git -C "$FASTER_PIPER_DIR" pull --ff-only
fi

echo "--------------------------------------------------"

# 3. 기존에 연결된 .yazi 심볼릭 링크 정리 (목록에서 빠진 플러그인 제거용)
find "$DEST_DIR" -maxdepth 1 -type l -name "*.yazi" -delete

# 4. faster-piper.yazi 심볼릭 링크 연결
ln -sfn "$FASTER_PIPER_DIR" "$DEST_DIR/faster-piper.yazi"
echo "[LINK] faster-piper.yazi"

# 5. 공식 모노레포에서 사용할 플러그인 목록
official_plugins=(
  "chmod.yazi"
  "compress.yazi"
  "diff.yazi"
  "jump-to-char.yazi"
  "smart-enter.yazi"
  "smart-filter.yazi"
  "toggle-pane.yazi"
)

# 6. 공식 플러그인 심볼릭 링크 연결
for plugin in "${official_plugins[@]}"; do
  if [[ -d "$OFFICIAL_DIR/$plugin" ]]; then
    ln -sfn "$OFFICIAL_DIR/$plugin" "$DEST_DIR/$plugin"
    echo "[LINK] $plugin"
  else
    echo "[WARN] Plugin not found: $plugin"
  fi
done

echo "--------------------------------------------------"

# 7. GNU Stow (-R: restow)로 $HOME에 재적용
if command -v stow >/dev/null 2>&1; then
  stow -d "$DOTFILES_DIR" -t "$HOME" -R yazi
  echo "[OK] Plugins updated and restowed successfully!"
else
  echo "[WARN] 'stow' not found. Links created, apply 'stow -R yazi' manually."
fi
