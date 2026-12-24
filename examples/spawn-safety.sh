#!/usr/bin/env sh
# spawn-safety：子进程收口闸：找出运行期链路里会闪黑窗、会起一层 shell 的子进程调用，并拦住「会 git push 却连 --help 都不给」的脚本。零依赖，一条命令看结论。
set -u
cd "$(dirname "$0")/../packages/spawn-safety" || exit 1
node src/check-spawn-usage.mjs
node src/check-spawn-usage.mjs --update
node src/check-spawn-usage.mjs --json
# 用法（把占位符换成你的目标再跑）：node src/check-spawn-usage.mjs <项目根>
echo "exit=$?"
