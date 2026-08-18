#!/bin/bash
# 安装 page-shot 和 proto-diff 到 ~/.local/bin（或指定目录）
set -e
DEST="${1:-$HOME/.local/bin}"
SRC="$(cd "$(dirname "$0")" && pwd)/bin"
mkdir -p "$DEST"
ln -sf "$SRC/page-shot" "$DEST/page-shot"
ln -sf "$SRC/proto-diff" "$DEST/proto-diff"
chmod +x "$SRC/page-shot" "$SRC/proto-diff"
echo "Installed to $DEST"
case ":$PATH:" in
  *":$DEST:"*) ;;
  *) echo "注意: $DEST 不在 PATH 中，把下面这行加到你的 shell 配置:"; echo "  export PATH=\"$DEST:\$PATH\"" ;;
esac
python3 -c "import playwright, PIL" 2>/dev/null || {
  echo "依赖缺失，请运行:"; echo "  pip3 install playwright pillow"; exit 1; }
echo "依赖检查通过 (playwright, pillow) ✓"
