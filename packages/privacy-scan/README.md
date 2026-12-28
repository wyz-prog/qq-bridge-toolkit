# privacy-scan

[![npm](https://img.shields.io/npm/v/privacy-scan.svg?label=npm)](https://www.npmjs.com/package/privacy-scan) [![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

![privacy-scan 跑起来](https://github.com/wyz-prog/qq-bridge-toolkit/raw/main/packages/privacy-scan/demo.svg)

提交/发布前扫描本机私料：本机用户名、用户目录、QQ/群号、疑似凭据。零配置——规则从运行环境自动推断，不依赖你手写配置文件。

*English:* Scan for your own personal data and credential-shaped strings before they reach a remote. Zero config. · [Full English README →](https://github.com/wyz-prog/qq-bridge-toolkit/blob/main/packages/privacy-scan/README.en.md)

English output: `npx privacy-scan --lang=en`（默认中文）· `--help --lang=en` 看英文用法

## 谁需要它

- 在 GitHub 上公开自己仓库、又没有安全团队帮你把关的人
- 写 demo 时把本机用户目录的绝对路径顺手贴进 README 或配置的人
- 示例代码里留了一串群号当占位符、提之前忘了换的人
- 本地调试时把带 token 的 curl 命令抄进文档的人

## 用法

```bash
npx privacy-scan --tracked-only
npx privacy-scan --staged   # 提交闸里用：只扫本笔暂存（ACMR），别会话的改动不算你的
# 退出码 0 = 干净（暂存为空也算 0，提示「跳过」）；1 = 有命中；2 = 拿不到文件清单
# 可选：--baseline=<file> 放行存量只拦新增；--update-baseline=<file> 重算存量指纹
```

## 跑一下会看到什么

```console
$ privacy-scan --root=demo
[privacy-scan] ❌ 新增 3 处问题：
  - [content] 本机用户目录（正/反斜杠都认，运行环境自动注入） → README.md  （命中片段：C:\Use…）
  - [content] 本机绝对路径（Windows 用户目录） → README.md  （命中片段：C:\Use…）
# 退出码 1：有命中。干净时是「✅ 没有新增敏感信息。」
```

## 接口

- privacy-scan — 扫全库跟踪文件（默认）
- --staged — 只扫本笔暂存（提交闸里用；别会话的改动不算你的）
- --tracked-only — 同上，显式写法
- --baseline=<文件> — 放行存量、只拦新增
- --update-baseline=<文件> — 重算存量指纹
- --root=<目录> — 扫别的目录（典型：公开副本的实物）
- --rules=<文件> — 用你自己的规则/放行表（默认读包内 privacy-rules.json）
- --lang=en — 英文输出（默认中文）
- --help / -h — 打用法，什么都不做

退出码：

- 0 = 干净（暂存为空也算 0，会提示跳过）
- 1 = 有命中
- 2 = 拿不到文件清单

## 安装

```bash
npm i -D privacy-scan
# 或直接 clone 本仓，在 packages/privacy-scan 下跑
```

## 接进 CI

```yaml
- run: npx privacy-scan
```

退出码非 0 就让这一步红，不需要再解析日志。第一次跑如果报的全是历史存量，按上面「用法」里给的固化参数跑一次把它记成基线，之后只拦新增。

## 它不做什么

- 不替代 gitleaks / truffleHog 这类专业密钥扫描——它只挡本机私料与常见凭据形态
- 不上传任何内容，也不做加密：全部在本机读文件、在本机出结论

## 和什么不是竞争

gitleaks / truffleHog 挡的是**公司密钥**（AK、私钥、token），要写规则文件、配 CI、学它的语法；privacy-scan 挡的是**你自己的信息**（用户名、用户目录、QQ/群号），零配置，跑起来就认你这台机器。两件事是分开的：前者防公司资产外流，后者防你把自己挂上去。可以一起用，也可以只用这个。

## 这套里还有谁

同一套思路做的，另外五个：`coverage-ratchet`、`git-guards`、`json-parse-gate`、`spawn-safety`、`test-teeth`。

装不装都不影响这个包单独工作；合起来正好是「一次提交该过的几道检查」——前面几道快、每次提交都该跑，后面几道要跑测试，放 CI。

## 和 husky / lint-staged 怎么配合

`husky` 管「什么时候跑」，`lint-staged` 管「只挑暂存文件」，都不判断什么算红 —— 那正是这个包干的事。

典型接法：husky 的 `pre-commit` 里跑 `npx privacy-scan`。判据不一样，就别硬塞进 lint-staged 那条命令里。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
