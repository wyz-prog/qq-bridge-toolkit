#!/usr/bin/env sh
# 一次提交该过的几道检查，按「快」和「慢」分两段。
# 在仓库根执行（先 npm i）。退出码 0 = 前段全过；非 0 = 有要处理的项。
set -e
cd "$(dirname "$0")/.." || exit 1

echo "== 前段：秒级，建议放进 .git/hooks/pre-commit =="
echo "（npx 第一次会从 registry 取包；完全离线时改成 node node_modules/包名/src/入口.mjs）"
npx privacy-scan --root=.
npx git-guards
npx json-parse-gate --root=.

echo ""
echo "== 后段：分钟级，建议放进 CI；它们要你自己的测试路径，这里只列命令 =="
echo "  覆盖率棘轮（先建基线，再戴棘轮，之后只许涨）："
echo "    npx coverage-ratchet --tests=YOUR_TESTS --update"
echo "    npx coverage-ratchet --tests=YOUR_TESTS"
echo "  测试有没有牙齿（往源码注入小变异，看测试杀不杀得掉）："
echo "    npx test-teeth --targets=YOUR_SRC --tests=YOUR_TESTS"
echo "  子进程会不会闪窗、套一层 shell、偷偷 git push："
echo "    npx spawn-safety --root=."
