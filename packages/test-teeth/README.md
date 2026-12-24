# test-teeth

变异冒烟：抽一批目标逐个注入小变异，看测试能不能杀掉；杀不掉就是测试没牙齿。支持白名单豁免与批内串扰单跑复验。

## 用法

```bash
node src/mutation-smoke.mjs            # 全量
node src/mutation-smoke.mjs --only=<目标>  # 单目标
```

## 安装

```bash
npm i -D test-teeth
# 或直接 clone 本仓，在 packages/test-teeth 下跑
```

## 它不做什么

- 不做覆盖率统计（那是 coverage-ratchet 的活）
- 只回答「测试能不能发现改坏的代码」，不评价代码风格
- 不内置 JS 解析器：缺 espree 时直接报缺并以 2 退出，不猜、不降级成假绿

## 约定

- 退出码 0 = 通过，非 0 = 有需要处理的项；不靠人读日志判断。
- 零配置可用；需要放行存量时用显式参数，不用改默认。
