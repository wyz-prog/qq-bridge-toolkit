# git-guards

四道 pre-commit 确定性闸：行尾统一（LF）、新增必须同步减负（net-zero）、改动风险必须可追溯（why/how 锚）、单文件体量与行数上限。

## 用法

```bash
node src/eol-guard.mjs --staged
node src/net-zero-gate.mjs --staged
node src/change-risk-gate.mjs
node src/file-cap-gate.mjs --staged
```

## 安装

```bash
npm i -D git-guards
# 或直接 clone 本仓，在 packages/git-guards 下跑
```

## 它不做什么

- 不替你写测试，只拦已知的坏提交形态
- 不是 git 的替代品，只是 hooks 里的一组检查

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
