#!/usr/bin/env sh
# test-teeth：变异冒烟：抽一批目标逐个注入小变异，看测试能不能杀掉；杀不掉就是测试没牙齿。支持白名单豁免与批内串扰单跑复验。
# 前置：需要 JS 解析器 espree（`npm i -D eslint --ignore-scripts` 会带上）。没有它不会假装通过，而是直接出「没有解析器就不出数」并以 2 退出。
# 前置：它注入变异的是你仓库里的目标文件与测试，空仓库里没有可改的东西。
set -u
cd "$(dirname "$0")/../packages/test-teeth" || exit 1
node src/mutation-smoke.mjs
# 用法（把占位符换成你的目标再跑）：node src/mutation-smoke.mjs --only=<目标>
echo "exit=$?"
