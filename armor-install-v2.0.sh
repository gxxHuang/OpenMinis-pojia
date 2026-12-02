#!/bin/sh
# ============================================================
#  armor-install-v2.0.sh -- v2.0 的旧入口
#
#  这个文件名保留，是为了让 README、教程、历史命令里已经发出去的
#  URL 继续可用。v2.1 的真身在 armor-install-v2.1.sh，内容完全一致。
#
#  用法与以前一样：
#    curl -fsSL .../armor-install-v2.0.sh | sh
#    curl -fsSL .../armor-install-v2.0.sh | sh -s verify
# ============================================================
URL="https://raw.githubusercontent.com/gxxHuang/OpenMinis-pojia/main/armor-install-v2.1.sh"

if [ $# -gt 0 ]; then
  curl -fsSL "$URL" | sh -s "$1"
else
  curl -fsSL "$URL" | sh
fi
