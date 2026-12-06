#!/bin/bash
# 在仓库目录里起静态服务并打开浏览器（相对脚本自身位置，仓库搬到哪都能用）
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8080
[ -f "$DIR/nai-dan-tree.html" ] || { echo "找不到 $DIR/nai-dan-tree.html"; read -r -p "回车关闭…" _; exit 1; }
cd "$DIR" || exit 1
while lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; do PORT=$((PORT+1)); done
echo "服务已启动：http://localhost:$PORT/nai-dan-tree.html"
echo "按 Ctrl+C 停止。"
( sleep 1.5; open "http://localhost:$PORT/nai-dan-tree.html" ) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
