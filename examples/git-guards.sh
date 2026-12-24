#!/usr/bin/env sh
# git-guards：五道 pre-commit 确定性闸：行尾统一（LF）、JSON 合法（含插件清单语义与公开仓 examples 一致性）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。一条命令跑完五道。
# json-gate 读的是暂存快照（git cat-file :path），不是工作树——工作树改好了、暂存里还是坏的照样拦。
# json-gate 遇到 plugins/<name>/manifest.json 会多做两项：files 点名的源文件必须存在、entry 必须在 files 里；其它 JSON 只判能不能解析。
# json-gate --root=<目录> 指向同时含 packages/ 与 examples/ 的导出仓时，追加审例子：每包要有同名 .sh、.sh 必须 cd 到自己的包目录、非注释行不许带 < >、README 与磁盘双向对得上。
# 统一入口在前一道拦下时就停，不继续跑后面的闸——否则第一处真问题会被后面几条噪音盖住。
set -u
cd "$(dirname "$0")/../packages/git-guards" || exit 1
node src/git-guards.mjs
node src/git-guards.mjs --only=json
node src/git-guards.mjs --help
node src/eol-guard.mjs --staged
node src/json-gate.mjs
node src/net-zero-gate.mjs --staged
node src/change-risk-gate.mjs
node src/file-cap-gate.mjs --staged
echo "exit=$?"
