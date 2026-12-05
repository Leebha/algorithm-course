#!/usr/bin/env bash
# 把 leebha.com「算法学习专栏」的生成产物同步进本仓库并推送到 GitHub。
# 用法：bash sync.sh            正常同步推送
#      DRY_RUN=1 bash sync.sh   只更新本地，不提交不推送
set -euo pipefail

SRC="${SRC:-$HOME/Doubao/chats/23186635888588802/leebha-site/site}"
REPO="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO"

if [[ ! -f "$SRC/algorithm.html" ]]; then
  echo "找不到课程产物：$SRC/algorithm.html" >&2
  exit 1
fi

# 产物结构：algorithm.html 作为首页，figs/ 逐期页面，总课表与进度文件原样带上
cp "$SRC/algorithm.html" index.html
[[ -f "$SRC/timetable.html" ]] && cp "$SRC/timetable.html" timetable.html
[[ -f "$SRC/algorithm-progress.json" ]] && cp "$SRC/algorithm-progress.json" algorithm-progress.json
mkdir -p figs
cp "$SRC"/figs/*.html figs/

N=$(ls figs/*.html 2>/dev/null | wc -l | tr -d ' ')
echo "本地已更新：共 ${N} 期"

if [[ "${DRY_RUN:-0}" == "1" ]]; then
  git status --short | head -20
  echo "DRY_RUN：未提交"
  exit 0
fi

git add -A
if git diff --cached --quiet; then
  echo "无变化，跳过提交"
  exit 0
fi

git commit -q -m "同步算法专栏：共 ${N} 期（$(date +%F)）"
git push -q origin main
echo "已推送 $(git rev-parse --short HEAD)：共 ${N} 期"