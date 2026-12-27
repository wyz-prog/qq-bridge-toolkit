# coverage-ratchet

[![npm](https://img.shields.io/npm/v/coverage-ratchet.svg?label=npm)](https://www.npmjs.com/package/coverage-ratchet)

> 中文版说明见 [README.md](./README.md)

Coverage that is only allowed to go up. It runs each test script on its own, records the number per
file, and fails when this run is below the last recorded one.

```bash
npx coverage-ratchet --tests=a.mjs,b.mjs   # run these test scripts, compare to the recorded baseline
npx coverage-ratchet --root=.              # where the repo root is (defaults to the script's repo)
npx coverage-ratchet --update              # reset the baseline — run once when adopting it
npx coverage-ratchet --json                # print a machine-readable verdict on the last line
```

Exit code 0 means at or above the floor, 1 means at least one file regressed, 2 means the arguments or
the environment are wrong.

## How it differs from nyc / c8

nyc and c8 **compute** coverage and show it to you. coverage-ratchet **remembers** the last number and
refuses to let it drop. It does not reimplement a coverage engine — it reads the numbers your test
runner already reports. Without a ratchet, coverage is a report; with one, it is a gate.

## Who it's for

- Anyone whose coverage slid from 40% to 39% and nobody noticed for six months.
- Anyone whose CI prints a coverage line and never fails on it.
- Anyone who added code, watched coverage quietly dip, and heard nothing in review.

## What it doesn't do

- It does not produce coverage reports — use your test framework's own.
- It is not a "number goes up" scoreboard: the floor only rises. Renaming a file makes it a new file
  with a fresh floor, which is the honest thing to do rather than pretending it is the same file.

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
