#!/usr/bin/env sh
# privacy-scan：提交/发布前扫描本机私料：本机用户名、用户目录、QQ/群号、疑似凭据。零配置——规则从运行环境自动推断，不依赖你手写配置文件。
set -u
cd "$(dirname "$0")/../packages/privacy-scan" || exit 1
node src/privacy-scan.mjs --tracked-only
node src/privacy-scan.mjs --staged
echo "exit=$?"
