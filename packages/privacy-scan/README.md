# privacy-scan

提交/发布前扫描本机私料：本机用户名、用户目录、QQ/群号、疑似凭据。零配置——规则从运行环境自动推断，不依赖你手写配置文件。

## 用法

```bash
node src/privacy-scan.mjs --tracked-only
# 退出码 0 = 干净；1 = 有命中
# 可选：--baseline=<file> 放行存量只拦新增；--update-baseline=<file> 重算存量指纹
```

## 安装

```bash
npm i -D privacy-scan
# 或直接 clone 本仓，在 packages/privacy-scan 下跑
```

## 它不做什么

- 不替代 gitleaks / truffleHog 这类专业密钥扫描——它只挡本机私料与常见凭据形态
- 不上传任何内容，也不做加密：全部在本机读文件、在本机出结论

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
