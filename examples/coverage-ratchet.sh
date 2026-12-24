#!/usr/bin/env sh
# coverage-ratchet：覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。
# 前置：用 --tests=a.mjs,b.mjs（或环境变量 COVERAGE_TESTS）指定「你仓库里的测试脚本」，工具对着这份清单记账。
# 不给 --tests 时会退回包内置清单——那是打包者自己仓库的测试集，在你的仓库里必然报不存在；从 0.1.1 起这不再是唯一选择。
# 外部首次使用是两步：先 `--update` 显式建一次基线（落在你仓库根），之后照常判定；注入清单但没有基线时会直接以 2 退出并说明原因，不会静默放行。
set -u
cd "$(dirname "$0")/../packages/coverage-ratchet" || exit 1
node src/coverage-gate.mjs --json --tests=scripts/test-a.mjs,scripts/test-b.mjs
echo "exit=$?"
