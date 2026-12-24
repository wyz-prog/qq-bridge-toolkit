#!/usr/bin/env sh
# json-parse-gate：JSON 校验闸：扫一棵树里所有 .json，坏一个就点名到行列并按退出码判红。零依赖，能直接放进 CI 一步。
set -u
cd "$(dirname "$0")/../packages/json-parse-gate" || exit 1
node src/json-gate.mjs
node src/json-gate.mjs --root=.
node src/json-gate.mjs --root=. --list
node src/json-gate.mjs --help
echo "exit=$?"
