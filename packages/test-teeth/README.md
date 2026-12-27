# test-teeth

[![npm](https://img.shields.io/npm/v/test-teeth.svg?label=npm)](https://www.npmjs.com/package/test-teeth) [![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

变异冒烟：抽一批目标逐个注入小变异，看测试能不能杀掉；杀不掉就是测试没牙齿。支持白名单豁免与批内串扰单跑复验。

*English:* Mutation smoke test: inject small mutants and check whether your tests actually kill them. · [Full English README →](https://github.com/wyz-prog/qq-bridge-toolkit/blob/main/packages/test-teeth/README.en.md)

## 谁需要它

- 测试全绿、但改坏一行代码测试还是全绿的人（测试没牙）
- 写了很多断言、其实只断言了「没报错」的人
- 想让 AI 帮忙补测试、又怕它写出「假装通过」的测试的人

## 用法

```bash
npx test-teeth            # 全量
npx test-teeth --only=<目标>  # 单目标
```

## 接口

- test-teeth — 全量跑
- --only=<目标> — 只跑一个目标
- --json — 机器可读
- --update — 重设基线
- --help / -h — 打用法，什么都不做

前置：需要 JS 解析器：npm i -D eslint --ignore-scripts 会带上 espree；没有解析器就不出数，会直说缺什么

退出码：

- 0 = 注入的变异全被杀掉
- 1 = 有存活变异（说明测试没牙齿）
- 2 = 环境不全（缺解析器 / 缺目标）

## 安装

```bash
npm i -D test-teeth
# 或直接 clone 本仓，在 packages/test-teeth 下跑
```

## 接进 CI

```yaml
- run: npx test-teeth
```

退出码非 0 就让这一步红，不需要再解析日志。第一次跑如果报的全是历史存量，按上面「用法」里给的固化参数跑一次把它记成基线，之后只拦新增。

## 它不做什么

- 不做覆盖率统计（那是 coverage-ratchet 的活）
- 只回答「测试能不能发现改坏的代码」，不评价代码风格
- 不内置 JS 解析器：缺 espree 时直接报缺并以 2 退出，不猜、不降级成假绿

## 和什么不是竞争

普通测试跑用例、看结果对不对；test-teeth 问的是另一个问题——**把代码故意改坏，测试能不能发现**。它不统计覆盖率（那是 coverage-ratchet 的活），也不评价代码风格，只回答「这套测试到底有没有用」。

## 这套里还有谁

同一套思路做的，另外五个：`coverage-ratchet`、`git-guards`、`json-parse-gate`、`privacy-scan`、`spawn-safety`。

装不装都不影响这个包单独工作；合起来正好是「一次提交该过的几道检查」——前面几道快、每次提交都该跑，后面几道要跑测试，放 CI。

## 和 husky / lint-staged 怎么配合

`husky` 管「什么时候跑」，`lint-staged` 管「只挑暂存文件」，都不判断什么算红 —— 那正是这个包干的事。

典型接法：husky 的 `pre-commit` 里跑 `npx test-teeth`。判据不一样，就别硬塞进 lint-staged 那条命令里。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
