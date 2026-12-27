# test-teeth

[![npm](https://img.shields.io/npm/v/test-teeth.svg?label=npm)](https://www.npmjs.com/package/test-teeth)

> 中文版说明见 [README.md](./README.md)

A mutation smoke test: pick a few targets, inject a small mutant into each, and see whether your tests
kill it. A mutant that survives means the tests have no teeth. Supports a whitelist for known-equivalent
mutants and re-runs a surviving target on its own to rule out cross-talk inside a batch.

```bash
npx test-teeth                  # every target
npx test-teeth --only=<target>  # one target
npx test-teeth --json           # machine-readable
npx test-teeth --update         # reset the baseline
```

Exit code 0 means every injected mutant was killed, 1 means at least one survived (your tests cannot
notice broken code), 2 means the environment is incomplete.

## How it differs from running your tests

Your tests ask "is the result correct". test-teeth asks a different question: **if the code were
deliberately broken, would the tests notice**. It does not measure coverage (that is coverage-ratchet's
job) and does not judge style. It answers one thing: are these tests load-bearing.

## Who it's for

- Anyone whose suite is green, who broke a line on purpose, and watched it stay green.
- Anyone who wrote many assertions that all amount to "it did not throw".
- Anyone asking an AI to write more tests and worried it will write tests that pass by pretending.

## What it doesn't do

- No coverage numbers — that is coverage-ratchet.
- No style judgements. Only "can the tests see broken code".
- It does not bundle a JS parser: with `espree` missing it reports the gap and exits 2. It does not
  guess and does not degrade into a fake green.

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
