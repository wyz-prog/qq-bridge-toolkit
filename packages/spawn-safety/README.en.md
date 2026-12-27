# spawn-safety

[![npm](https://img.shields.io/npm/v/spawn-safety.svg?label=npm)](https://www.npmjs.com/package/spawn-safety)

> 中文版说明见 [README.md](./README.md)

Find the child-process calls that will flash a console window at runtime or start an extra shell, plus
scripts that would `git push` but cannot even answer `--help`. One command, one verdict, zero
dependencies.

```bash
npx spawn-safety .            # scan <dir>/src, report shell:true and new calls missing windowsHide
npx spawn-safety --json       # machine-readable, including the outbound list
npx spawn-safety --update     # record the current windowsHide-less call sites as the baseline
```

Real output (messages are in Chinese — see "Output language" below):

```text
$ spawn-safety .
[check-spawn-usage] src 子进程调用 1 处；shell:true 1；缺隐藏基线内 0
  ✗ 1 处 shell:true（运行期不该起 shell）：
    src/run.mjs:2  spawn
```

Exit code 0 means it passed (possibly with notes), 1 means something is red.

## How it differs from eslint's no-child-process

A lint rule like `no-child-process` decides **whether you may use** child processes at all — a blanket
ban. spawn-safety assumes you will use them and checks **whether the call is buttoned up**: did it start
a shell, is the window hidden, does a script with a dangerous default action have a way out that never
leaves the machine. The former forbids the pattern; the latter puts a seatbelt on it.

## Who it's for

- Anyone running a Node service on Windows who sees a console window blink and cannot find who opened it.
- Anyone who wrote an ops script that pushes or deletes and worries about one fat-fingered command.
- Anyone building code with an AI assistant, accumulating `spawn` calls nobody ever reviewed for
  `windowsHide`.
- Anyone who wants "no shell" as a hard CI constraint without adopting a big framework.

## What it doesn't do

- Not a code audit: it looks at the options passed to child processes and at a script's own command-line
  exits, not at your business logic.
- It will not edit your code or add `windowsHide` for you — it names the call site and stops.

## Output language

**The tool currently prints in Chinese.** An English output mode is on the roadmap — it will land
before this project goes after an international audience. The verdicts are exit codes, so automation
never depends on the language.

## The rest of the suite

| package | what it blocks |
|---|---|
| privacy-scan | your own personal data |
| git-guards | five pre-commit gates: line endings, JSON validity, net-zero additions, change traceability, file size |
| coverage-ratchet | coverage regressions, only for code you actually changed |
| test-teeth | tests that pass even when the code under test is broken |
| json-parse-gate | malformed JSON in config and manifests |
| spawn-safety | unsafe child-process dispatch |

They compose (`npx git-guards` runs five at once) but none of them requires the others.

MIT licensed.
