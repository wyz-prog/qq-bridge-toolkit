#!/usr/bin/env sh
# coverage-ratchet：覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。
# 前置：它对着「你仓库里的测试脚本清单」记账，所以退出码取决于你的仓库内容。
# 在空仓库里直接跑会以 2 退出并在首行说明「没找到测试文件」——那不是坏了，是还没给它东西跑。
set -u
cd "$(dirname "$0")/../packages/coverage-ratchet" || exit 1
node src/coverage-gate.mjs --json
echo "exit=$?"
