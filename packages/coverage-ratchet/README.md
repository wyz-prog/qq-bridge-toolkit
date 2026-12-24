# coverage-ratchet

覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。

## 用法

```bash
node src/coverage-gate.mjs --json
# 末行 JSON 是判定；退出码 0 = 达标
```

## 安装

```bash
npm i -D coverage-ratchet
# 或直接 clone 本仓，在 packages/coverage-ratchet 下跑
```

## 它不做什么

- 不生成覆盖率报告（用你测试框架自带的）
- 不只追数字：地板只升不降，文件改名会被当成新文件重新计算

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
