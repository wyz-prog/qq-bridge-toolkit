# coverage-ratchet

覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。

## 谁需要它

- 覆盖率从 40% 掉到 39% 但没人发现、过半年才对上账的人
- CI 里 coverage 只打印一行数字、从来不拦的人
- 加了新代码覆盖率悄悄下滑、review 时没人提的人

## 用法

```bash
node src/coverage-gate.mjs --json --tests=scripts/test-a.mjs,scripts/test-b.mjs
# 末行 JSON 是判定；退出码 0 = 达标
# 不给 --tests 时用包内置清单（那是本仓自己的测试集，外部仓库请显式传）
```

## 安装

```bash
npm i -D coverage-ratchet
# 或直接 clone 本仓，在 packages/coverage-ratchet 下跑
```

## 接进 CI

```yaml
- run: npx coverage-ratchet
```

退出码非 0 就让这一步红，不需要再解析日志。第一次跑如果报的全是历史存量，按上面「用法」里给的固化参数跑一次把它记成基线，之后只拦新增。

## 它不做什么

- 不生成覆盖率报告（用你测试框架自带的）
- 不只追数字：地板只升不降，文件改名会被当成新文件重新计算

## 和什么不是竞争

nyc / c8 负责**算出**覆盖率给你看；coverage-ratchet 负责**记住上次多少**、这次少了就拦。它不重复造轮子，直接用你测试框架报出来的数字。缺了它，覆盖率是报表；有了它，覆盖率是闸。

## 这套里还有谁

另外三个：`git-guards`、`json-parse-gate`、`privacy-scan`、`spawn-safety`、`test-teeth`。同一套思路做的，装不装都不影响这个包单独工作。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
