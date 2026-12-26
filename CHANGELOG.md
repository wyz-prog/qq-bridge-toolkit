# Changelog

Only user-facing changes. The six tools are released independently, so versions differ per package.

## 2026-12-27

**All packages**

- Package pages now lead with **a demo of the real output** — a ~1 KB hand-generated SVG built from
  actual captured runs, not a mockup — plus **npm and CI badges**.
- Every command in **Usage** is now copy-pasteable as `npx <name>`. It previously showed the in-repo
  form (`node src/xxx.mjs`), which fails for anyone who installed from npm.
- **What you'll see** shows verbatim output captured by actually running each tool. Two packages
  (`coverage-ratchet`, `test-teeth`) do not have this section yet: we could not capture a trustworthy
  run, and an invented sample is worse than none — you'd compare it against your own output and think
  the package is broken.

| package | version |
|---|---|
| privacy-scan | 0.1.11 |
| git-guards | 0.1.12 |
| coverage-ratchet | 0.1.11 |
| test-teeth | 0.1.10 |
| json-parse-gate | 0.1.9 |
| spawn-safety | 0.1.11 |

### Fixed — git-guards

**Running `npx git-guards` from an npm install used to crash immediately.** Three of the five gates
resolved the repository root as "the parent directory of the script" — correct inside this repo, but
that path is `node_modules/git-guards` once installed. They now ask git instead
(`git rev-parse --show-toplevel`) and fall back to the script's parent only when git cannot answer.
If you tried git-guards and it blew up with a git error, this was why. Please retry.

## 2026-12-26

**All packages** — first public release.

Six zero-config gates for Git and test hygiene: `privacy-scan`, `git-guards`, `coverage-ratchet`,
`test-teeth`, `json-parse-gate`, `spawn-safety`. Each works on its own; `npx git-guards` runs five of
them in a single command.
