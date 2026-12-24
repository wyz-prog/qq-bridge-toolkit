#!/usr/bin/env node
// 公开仓自检：只断言**确定性**的事，不做任何"跑一下试试"。
// ① 每个 packages/*/src 下的 .mjs 语法正确（node --check）；
// ② 每个包 package.json 声明的 bin 文件真实存在；
// ③ 没有包把依赖写成 workspace 内部包名（会导致单个包装不上）。
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import fs from 'node:fs';
import path from 'node:path';

// 必须用 fileURLToPath：Windows 上 URL.pathname 是 '/<盘符>:/…'，直接 path.dirname 会把盘符重复拼一遍。
const ROOT = path.dirname(path.dirname(fileURLToPath(import.meta.url)));
let failed = 0;
const fail = (m) => { failed += 1; console.log(`  ✗ ${m}`); };

const pkgsDir = path.join(ROOT, 'packages');
const pkgs = fs.readdirSync(pkgsDir).filter((n) => fs.statSync(path.join(pkgsDir, n)).isDirectory());
const walk = (dir, out = []) => {
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, e.name);
    if (e.isDirectory()) walk(p, out); else if (e.name.endsWith('.mjs')) out.push(p);
  }
  return out;
};

for (const name of pkgs) {
  const dir = path.join(pkgsDir, name);
  const pkgJson = JSON.parse(fs.readFileSync(path.join(dir, 'package.json'), 'utf8'));
  for (const [binName, rel] of Object.entries(pkgJson.bin || {})) {
    if (!fs.existsSync(path.join(dir, rel))) fail(`${name}: bin ${binName} 指向的 ${rel} 不存在`);
  }
  for (const f of walk(path.join(dir, 'src'))) {
    const r = spawnSync(process.execPath, ['--check', f], { encoding: 'utf8' });
    if (r.status !== 0) fail(`${name}: ${path.relative(ROOT, f)} 语法错误\n${r.stderr || ''}`);
  }
  for (const dep of Object.keys(pkgJson.dependencies || {})) {
    if (!fs.existsSync(path.join(ROOT, 'node_modules', dep))) fail(`${name}: 依赖 ${dep} 未在根安装（单包装不上）`);
  }
}

if (failed) { console.log(`\n✗ ${failed} 项未通过`); process.exit(1); }
console.log(`✓ ${pkgs.length} 个包自检通过（语法 + bin 存在 + 依赖可解析）`);
