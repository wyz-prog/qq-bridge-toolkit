# qq-bridge-toolkit

一组零配置的 Git/测试门禁小工具。每个包都能单独装，互不依赖。

| 包 | 做什么 |
|---|---|
| `coverage-ratchet` | 覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。 |
| `git-guards` | 四道 pre-commit 确定性闸：行尾统一（LF）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。 |
| `privacy-scan` | 提交/发布前扫描本机私料：本机用户名、用户目录、QQ/群号、疑似凭据。零配置——规则从运行环境自动推断，不依赖你手写配置文件。 |
| `test-teeth` | 变异冒烟：抽一批目标逐个注入小变异，看测试能不能杀掉；杀不掉就是测试没牙齿。支持白名单豁免与批内串扰单跑复验。 |

## 快速开始

```bash
npm i
node scripts/smoke.mjs
```

每个包也可以单独跑，例如：

```bash
node packages/privacy-scan/src/privacy-scan.mjs --root=.
```

每个包一个可直接复制的示例，见 [`examples/`](./examples/)（先 `npm i`，再进对应 `packages/<name>/` 执行）。

## 贡献

每个包在自己的 `packages/<name>/` 里自成一体：改一个包不影响别的包，PR 只改一个目录即可。

CI 只做一件事：对每个 `src/**/*.mjs` 跑 `node --check`（语法）+ 校验每个包声明的 `bin` 文件真实存在。
它不做「假装通过」的门禁——没测到的就不写进 README。
