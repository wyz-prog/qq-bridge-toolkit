# git-guards

[![npm](https://img.shields.io/npm/v/git-guards.svg?label=npm)](https://www.npmjs.com/package/git-guards) [![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

![git-guards 跑起来](https://github.com/wyz-prog/qq-bridge-toolkit/raw/main/packages/git-guards/demo.svg)

五道 pre-commit 确定性闸：行尾统一（LF）、JSON 合法（含插件清单语义与公开仓 examples 一致性）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。一条命令跑完五道。

*English:* Five pre-commit gates in one command: line endings, JSON validity, net-zero additions, change traceability, file size. · [Full English README →](https://github.com/wyz-prog/qq-bridge-toolkit/blob/main/packages/git-guards/README.en.md)

## 谁需要它

- 跟 AI 一起写代码、一次提交几百行、事后看不出到底改了哪的人
- 多人或多 agent 共用一个仓、老有人悄悄动不相关文件的人
- 被「顺手改了个格式」这种提交坑过、想让它留个痕的人

## 用法

```bash
npx git-guards                # 跑全部五道（默认带 --staged）
npx git-guards --only=json      # 只跑某一道：eol|json|net-zero|change-risk|file-cap
npx git-guards --help           # 看完整说明
# 退出码 0 = 五道全过；1 = 至少一道拦下；2 = 参数不对或某道脚本缺失
# 放进 pre-commit：echo 'npx git-guards' > .git/hooks/pre-commit && chmod +x .git/hooks/pre-commit

# 也可以单跑某一道（参数与退出码各自独立）
npx git-guards --staged
npx git-guards                   # --root=<公开仓> 额外审 examples
npx git-guards --staged
npx git-guards
npx git-guards --staged
```

## 跑一下会看到什么

```console
$ git-guards            # 在一个正在提交的仓库里
json-gate: 本笔没有 JSON 文件，跳过
✓ 本笔没有净增代码文件（改/删/搬都不算净增）
✓ git-guards：5 道全过
# 退出码 0。任何一道拦下就停在那道，并说清是哪道、为什么
```

## 接口

- git-guards — 跑全部五道（依次执行，前一道拦下就停）
- --only=eol|json|net-zero|change-risk|file-cap — 只跑其中一道
- --lang=en — 英文输出（默认中文；五道子闸自己的输出仍是中文，未逐个翻译）
- --help — 看说明
- 单跑某一道：eol-guard / json-gate / net-zero-gate / change-risk-gate / file-cap-gate，参数与退出码各自独立

退出码：

- 0 = 全部通过
- 1 = 至少一道拦下（会打印是哪道、为什么）
- 2 = 参数不对，或某个闸脚本缺失

## 安装

```bash
npm i -D git-guards
# 或直接 clone 本仓，在 packages/git-guards 下跑
```

## 接进 CI

```yaml
- run: npx git-guards
```

退出码非 0 就让这一步红，不需要再解析日志。第一次跑如果报的全是历史存量，按上面「用法」里给的固化参数跑一次把它记成基线，之后只拦新增。

## 它不做什么

- 不替你写测试，只拦已知的坏提交形态
- 不是 git 的替代品，只是 hooks 里的一组检查

## 和什么不是竞争

husky / lint-staged 管的是**格式与 lint**（空格、分号、import 顺序）；git-guards 管的是**这笔改动该不该合**——有没有顺手动别人的文件、有没有只加不减、改动说得清为什么。前者是代码卫生，后者是改动纪律。两道可以叠着用，也可以只用一道。

## 这套里还有谁

同一套思路做的，另外五个：`coverage-ratchet`、`json-parse-gate`、`privacy-scan`、`spawn-safety`、`test-teeth`。

装不装都不影响这个包单独工作；合起来正好是「一次提交该过的几道检查」——前面几道快、每次提交都该跑，后面几道要跑测试，放 CI。

## 和 husky / lint-staged 怎么配合

`husky` 管「什么时候跑」，`lint-staged` 管「只挑暂存文件」，都不判断什么算红 —— 那正是这个包干的事。

典型接法：husky 的 `pre-commit` 里跑 `npx git-guards`。判据不一样，就别硬塞进 lint-staged 那条命令里。

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
