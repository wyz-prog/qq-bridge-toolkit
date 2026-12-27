# qq-bridge-toolkit

[![ci](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

零配置的 Git / 测试门禁小工具。每个包单独装就能用，互相没有依赖。

给谁用的：一个人同时维护几个仓库、又不想给每个仓库单独配一套流水线的人。

没有安全团队替你审、没有平台组帮你写 CI，只有你和一次 `git push`。

## 你怕什么，就装哪个

| 包 | 它管的那件事 |
|---|---|
| `privacy-scan` | 别把私料带上：本机用户名、用户目录、QQ/群号、疑似凭据 |
| `git-guards` | 别把仓库形状搞坏：行尾、改动的 JSON、体量、净增、改动理由 |
| `json-parse-gate` | 别把坏 JSON 提交上去：全树扫，坏在哪行列说哪行列 |
| `coverage-ratchet` | 覆盖率只许涨：每个测试单跑记账，红了点出是哪个文件 |
| `test-teeth` | 测试真能咬人：往代码里注小错，测试杀不掉就判它没牙 |
| `spawn-safety` | 子进程别闪黑窗、别套一层 shell、别偷偷 git push |

不想先克隆？直接 `npx`，跑完不满意就当没发生过：

```bash
npx privacy-scan --help     # 先看它查什么，不读你的文件
npx privacy-scan --staged   # 在已 git add 的仓里跑：只扫本笔暂存，别处不算你的
npx git-guards              # 五道提交前检查合成一条，退出码判红
```

`npx` 每次临时拉包、比本地装慢，胜在零成本试；决定长期用再 `npm i -D`，那条见下面「快速开始」。

## 串起来正好是一条链

一次提交从「改完」到「推上去」，正好经过这六道。下面这段可以直接复制进终端：

```bash
git add .
# 每次提交都跑（快）：
npx privacy-scan      # 别把私料带上
npx git-guards        # 别把仓库形状搞坏
npx json-parse-gate   # 别把坏 JSON 交上去
# 放到 CI 或发版前（慢，要跑测试）：
npx coverage-ratchet  # 覆盖率只许涨
npx test-teeth        # 测试真能咬人
npx spawn-safety      # 子进程别闪窗、别乱推
```

前三道是 `npm i -D` 装了才有 `npx`；没装也能用 `npx` 临时拉（首次会慢几秒）。

装一个就多一道检查，不影响别的；全装上也不互相拖累——谁挂了都不会让别的不跑。

节奏不一样：前三道每次都该跑；后三道要跑测试、要注变异，慢，通常放 CI 或发版前。

## 真跑一遍是什么样

对一棵 46 个文件的仓库跑前段三道，原样输出：

```
$ node packages/privacy-scan/src/privacy-scan.mjs --root=.
[privacy-scan] 规则来源：仅内置默认（建议补 privacy-rules.json）
[privacy-scan] 扫描文件数：46（来源：git ls-files）
[privacy-scan] ✅ 没有新增敏感信息。

$ node packages/git-guards/src/git-guards.mjs
✓ 本笔没有净增代码文件（改/删/搬都不算净增）
✓ git-guards：5 道全过

$ node packages/json-parse-gate/src/json-gate.mjs --root=.
json-gate: ✓ 7 个 JSON 文件都能解析、examples 7 个 .sh 与包一一对应
```

全过时就是这样：每道只说一句结论，不刷屏。哪道没过，它会点名到文件和行号，用退出码判红。

## 为什么不合成一个包

这六件事的节奏差太远：扫私料每次提交都该跑，`test-teeth` 要往代码里注小错再整批跑测试，几分钟起。合成一个包就只能按最慢的那道跑，或者给每件事再配一堆开关——那还不如分开装。

分开还有个好处：你可以只留咬得住你的那几道。只被覆盖率坑过，就只装 `coverage-ratchet`。

## 为什么不是 husky + lint-staged

这两样解决的是「什么时候跑」，不是「跑什么」。husky 负责挂钩子，lint-staged 负责把暂存文件筛出来喂给命令 —— 喂什么、什么算红，它们不管。

所以不是二选一：husky 挂 `pre-commit`，钩子里跑 `privacy-scan` 和 `git-guards`；`pre-push` 里跑剩下几道。这六个包就是钩子里那几条命令。

如果你要的只是「ESLint / Prettier 在提交前跑一遍」，那 husky + lint-staged 就够了，不需要这些 —— 它们管的是 linter 不管的几件事：本机私料带出去了没有、仓库形状有没有被搞坏、测试还咬不咬得住人。

## 这套东西从哪来

这六个包都是从同一个工程里剥出来的：那套工程要把外部消息接进 agent、再把回答发回去，一边跑一边攒下了这些「提交前该守的检查」。拆出来后每个都零依赖、能单独发。

母工程（桥接本体，不在 npm 上）在 [wyz-prog/qq-bridge-public](https://github.com/wyz-prog/qq-bridge-public)。只想给仓库加几道门，留在这儿就够了。

中文长文在掘金专栏 [「提交前检查小闸」](https://juejin.cn/column/7723511332868603958)：[六道闸各自拦什么](https://juejin.cn/post/7723619048780611626)、[串成一条链后的真实输出](https://juejin.cn/post/7723619048780726314)。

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
