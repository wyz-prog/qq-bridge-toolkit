#!/usr/bin/env node
// git 可执行文件定位（2026-12-21）
//
// 为什么要它：本机 git 不在 PATH 里（装在 D:\tools\Git2\cmd），于是
// `spawnSync('git', ['ls-files'])` 直接失败、stdout 为空 —— 而按「过滤未入库文件」写的闸
// 会把空集合当成「没有要查的文件」照常报绿。判据静默空转比判据红更危险：它会让人以为查过了。
// 所以统一走这里：能定位就返回路径，定位不到就抛，调用方按失败处理（fail closed）。
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

const CANDIDATES = [
  'git',
  'D:/tools/Git2/cmd/git.exe',
  'C:/Program Files/Git/cmd/git.exe',
  '/usr/bin/git',
  '/usr/local/bin/git',
];

let cached;

/** 返回可用的 git 可执行文件；定位不到抛错。opts 只给测试用（不走缓存）。 */
export function gitBin(opts = {}) {
  const explicit = opts.env?.GIT_BIN ?? process.env.GIT_BIN;
  const noCache = Boolean(opts.candidates || explicit);
  if (cached && !noCache) return cached;
  const list = opts.candidates ?? (explicit ? [explicit, ...CANDIDATES] : CANDIDATES);
  for (const candidate of list) {
    if (candidate.includes('/') || candidate.includes('\\')) {
      if (!fs.existsSync(candidate)) continue;
    }
    const r = spawnSync(candidate, ['--version'], { encoding: 'utf8', windowsHide: true });
    if (r.status === 0) {
      if (!noCache) cached = candidate;
      return candidate;
    }
  }
  throw new Error(`找不到可用的 git（试过：${list.join(' / ')}）；设 GIT_BIN 指过去，别让判据静默空转`);
}

/**
 * 当前目录属于哪个 git 仓库的根（取不到返回空串）。
 *
 * 2026-12-27（发布 git-guards 后实测发现）：五道闸里有三道把仓根写成
 * 「脚本自己所在目录的上一级」。在主仓内跑是对的，但装成 npm 包后上一级是
 * node_modules/git-guards，不是用户的仓库 —— `npx git-guards` 会直接崩在
 * git diff（fatal: not a git repository），而包页面上承诺的是「装了就拦」。
 * 改为先问 git 这个工作目录属于哪个仓，问不到再由调用方退回脚本相对位置。
 */
export function repoRootOf(cwd = process.cwd()) {
  const r = spawnSync(gitBin(), ['rev-parse', '--show-toplevel'], { cwd, encoding: 'utf8', windowsHide: true, stdio: ['ignore', 'pipe', 'ignore'] });
  if (r.status !== 0) return '';
  // git 在 Windows 上回的是正斜杠（D:/repo），下游 path.join 能吃但拼出来的字符串会混斜杠；
  // 统一 resolve 成本平台本地的规范形态，调用方拿到的就一定是可直接比对的绝对路径。
  const trimmed = String(r.stdout || '').trim();
  return trimmed ? path.resolve(trimmed) : '';
}

