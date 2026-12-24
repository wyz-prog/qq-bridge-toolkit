#!/usr/bin/env sh
# git-guards：四道 pre-commit 确定性闸：行尾统一（LF）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。
set -u
cd "$(dirname "$0")/../packages/git-guards" || exit 1
node src/eol-guard.mjs --staged
node src/net-zero-gate.mjs --staged
node src/change-risk-gate.mjs
node src/file-cap-gate.mjs --staged
echo "exit=$?"
