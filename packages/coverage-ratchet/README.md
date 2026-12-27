# coverage-ratchet

[![npm](https://img.shields.io/npm/v/coverage-ratchet.svg?label=npm)](https://www.npmjs.com/package/coverage-ratchet) [![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。

*English:* Coverage ratchet that only lets coverage go up, measured per test script. · [Full English README →](https://github.com/wyz-prog/qq-bridge-toolkit/blob/main/packages/coverage-ratchet/README.en.md)

## 谁需要它

- 覆盖率从 40% 掉到 39% 但没人发现、过半年才对上账的人
- CI 里 coverage 只打印一行数字、从来不拦的人
- 加了新代码覆盖率悄悄下滑、review 时没人提的人

## 用法

```bash
npx coverage-ratchet --json --tests=scripts/test-a.mjs,scripts/test-b.mjs
# 末行 JSON 是判定；退出码 0 = 达标
# 不给 --tests 时用包内置清单（那是本仓自己的测试集，外部仓库请显式传）
```

## 接口

- coverage-ratchet --tests=<a.mjs,b.mjs> — 指定要跑的测试（外部仓库必给）
- --root=<仓库根> — 指定仓库根（默认脚本所在仓库）
- --json — 末行输出 JSON 判定
- --update — 重设基线（首次接入跑一次）
- --help / -h — 打用法，什么都不做

退出码：

- 0 = 达标（首次无基线时的说明性通过也算 0）
- 1 = 有文件退步
- 2 = 参数或环境不对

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

同一套思路做的，另外五个：`git-guards`、`json-parse-gate`、`privacy-scan`、`spawn-safety`、`test-teeth`。

装不装都不影响这个包单独工作；合起来正好是「一次提交该过的几道检查」——前面几道快、每次提交都该跑，后面几道要跑测试，放 CI。

## 和 husky / lint-staged 怎么配合

`husky` 管「什么时候跑」，`lint-staged` 管「只挑暂存文件」，都不判断什么算红 —— 那正是这个包干的事。

典型接法：husky 的 `pre-commit` 里跑 `npx coverage-ratchet`。判据不一样，就别硬塞进 lint-staged 那条命令里。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
