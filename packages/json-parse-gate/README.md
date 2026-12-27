# json-parse-gate

[![npm](https://img.shields.io/npm/v/json-parse-gate.svg?label=npm)](https://www.npmjs.com/package/json-parse-gate) [![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

![json-parse-gate 跑起来](https://github.com/wyz-prog/qq-bridge-toolkit/raw/main/packages/json-parse-gate/demo.svg)

JSON 校验闸：扫一棵树里所有 .json，坏一个就点名到行列并按退出码判红。零依赖，能直接放进 CI 一步。

*English:* Fail the build on any malformed JSON in the tree, with file and line. Zero dependencies. · [Full English README →](https://github.com/wyz-prog/qq-bridge-toolkit/blob/main/packages/json-parse-gate/README.en.md)

English output: `npx json-parse-gate --lang=en`（默认中文）· `--help --lang=en` 看英文用法

## 谁需要它

- 手改配置、JSON 里少个逗号就跑不起来、报错只说「Unexpected token」的人
- 想在 CI 里加一条「提交进去的 JSON 必须能解析」、又不想为此引一堆依赖的人
- 仓库里 .json 攒到几百个、谁也说不清是不是全都合法的人

## 用法

```bash
npx json-parse-gate                      # 只查 git 暂存区里改动的 JSON（提交前一步）
npx json-parse-gate --root=.              # 全仓模式：扫当前目录下所有 .json
npx json-parse-gate --root=. --list       # 只报数量，不判红（退出码恒 0）
npx json-parse-gate --help                # 只打用法
# 退出码 0 = 全都能解析；1 = 有坏 JSON（点名到行/列）；2 = 连是不是 git 仓库都判不了
```

## 跑一下会看到什么

```console
$ json-parse-gate --root=demo
json-gate: ✗ 1 处问题（坏的东西会一路坏到用户手里才炸）
  - package.json：Expected ',' or '}' after property value in JSON at position 17 (line 1 column 18)（第 1 行第 18 列）
# 退出码 1。干净时是「✓ 6 个 JSON 文件都能解析」
```

## 接口

- json-parse-gate — 只查 git 暂存区里改动的 JSON（提交前一步）
- --root=<目录> — 全仓模式：扫该目录下所有 .json
- --root=<目录> --list — 只报数量，不判红（退出码恒 0）
- --lang=en — 英文输出（默认中文）
- --help / -h — 打用法

退出码：

- 0 = 全都能解析
- 1 = 有坏 JSON
- 2 = 连「当前目录是不是 git 仓库」都判断不了

## 安装

```bash
npm i -D json-parse-gate
# 或直接 clone 本仓，在 packages/json-parse-gate 下跑
```

## 接进 CI

```yaml
- run: npx json-parse-gate
```

退出码非 0 就让这一步红，不需要再解析日志。第一次跑如果报的全是历史存量，按上面「用法」里给的固化参数跑一次把它记成基线，之后只拦新增。

## 它不做什么

- 不格式化也不自动修：只报坏在哪一行哪一列，改不改你自己来
- 不是 JSON Schema 校验：不判字段类型、取值范围、必填项是否合理
- 不认识 JSON5 / JSONC（注释、尾逗号），遇到会按标准 JSON 报错

## 和什么不是竞争

jsonlint / jq 校验单个文件或一条流；这个扫一棵树、按退出码汇总，顺带检查插件清单的语义字段（缺 entry、files 点名的文件不存在这类只在打包时才炸的问题）。校验一个文件用它没必要，仓库级检查才划算。

## 这套里还有谁

同一套思路做的，另外五个：`coverage-ratchet`、`git-guards`、`privacy-scan`、`spawn-safety`、`test-teeth`。

装不装都不影响这个包单独工作；合起来正好是「一次提交该过的几道检查」——前面几道快、每次提交都该跑，后面几道要跑测试，放 CI。

## 和 husky / lint-staged 怎么配合

`husky` 管「什么时候跑」，`lint-staged` 管「只挑暂存文件」，都不判断什么算红 —— 那正是这个包干的事。

典型接法：husky 的 `pre-commit` 里跑 `npx json-parse-gate`。判据不一样，就别硬塞进 lint-staged 那条命令里。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
