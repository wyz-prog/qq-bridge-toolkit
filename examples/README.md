# 例子

每个 `.sh` 对应一个包，**在 `packages/<name>/` 里执行**（先 `npm i`）。
退出码 0 = 通过；非 0 = 有需要处理的项，会打印是哪一处。

| 例子 | 包 | 做什么 |
|---|---|---|
| [`coverage-ratchet.sh`](./coverage-ratchet.sh) | `coverage-ratchet` | 覆盖率棘轮：每个测试脚本单跑一次并记账，只允许覆盖率往上走；红了直接说清是哪个文件红了、是单跑红还是批内偶发。 |
| [`git-guards.sh`](./git-guards.sh) | `git-guards` | 五道 pre-commit 确定性闸：行尾统一（LF）、JSON 合法（含插件清单语义与公开仓 examples 一致性）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。一条命令跑完五道。 |
| [`json-parse-gate.sh`](./json-parse-gate.sh) | `json-parse-gate` | JSON 校验闸：扫一棵树里所有 .json，坏一个就点名到行列并按退出码判红。零依赖，能直接放进 CI 一步。 |
| [`privacy-scan.sh`](./privacy-scan.sh) | `privacy-scan` | 提交/发布前扫描本机私料：本机用户名、用户目录、QQ/群号、疑似凭据。零配置——规则从运行环境自动推断，不依赖你手写配置文件。 |
| [`spawn-safety.sh`](./spawn-safety.sh) | `spawn-safety` | 子进程收口闸：找出运行期链路里会闪黑窗、会起一层 shell 的子进程调用，并拦住「会 git push 却连 --help 都不给」的脚本。零依赖，一条命令看结论。 |
| [`test-teeth.sh`](./test-teeth.sh) | `test-teeth` | 变异冒烟：抽一批目标逐个注入小变异，看测试能不能杀掉；杀不掉就是测试没牙齿。支持白名单豁免与批内串扰单跑复验。 |
| [`all-at-once.sh`](./all-at-once.sh) | 六个一起 | 一次提交该过的几道检查：前段秒级真跑，后段只打印命令 |

`all-at-once.sh` 要在**仓库根**执行（其它例子的目录约定是 `packages/<name>/`，这个不一样）：
它前段跑的那三道是零配置的，后三道要你自己的测试路径，所以只把命令打出来、不假装跑过。

Windows 上把 `.sh` 的内容逐行贴进 PowerShell 也能跑（都是普通 `node` 调用）。

注意：`coverage-ratchet` 与 `test-teeth` 是对着**你自己的仓库内容**工作的——
空仓库里它们会以非 0 退出，并在首行说明「缺什么」（没测试清单 / 没装解析器），那不是坏了。
