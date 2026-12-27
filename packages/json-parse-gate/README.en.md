# json-parse-gate

[![npm](https://img.shields.io/npm/v/json-parse-gate.svg?label=npm)](https://www.npmjs.com/package/json-parse-gate)

> 中文版说明见 [README.md](./README.md)

Scan a whole tree of `.json` files and fail on the first one that does not parse — naming the file and
the line, and deciding by exit code. Zero dependencies, so it drops into CI as one step.

```bash
npx json-parse-gate                 # only the JSON files staged in this commit
npx json-parse-gate --root=.        # whole-tree mode: every .json under the directory
npx json-parse-gate --root=. --list # report the count only, never fail (exit 0)
```

Real output (messages are in Chinese — see "Output language" below):

```text
$ json-parse-gate --root=demo
json-gate: ✗ 1 处问题（坏的东西会一路坏到用户手里才炸）
  - package.json：Expected ',' or '}' after property value in JSON at position 17 (line 1 column 18)（第 1 行第 18 列）
```

Exit code 0 means everything parses, 1 means a bad file, 2 means it could not even decide whether the
directory is a git repository.

## Beyond parsing

For `plugins/<name>/manifest.json` it also checks the semantics a packager needs: `version`, `entry`
and a `files` map must exist, every file named in `files` must be on disk (or staged), and `entry`
must be one of them. Those mistakes only surface at packaging time otherwise.

In `--root` mode, if the directory has `examples/` next to `packages/`, it cross-checks that each package
has a matching example script and that `examples/README.md` links to all of them.

## Who it's for

- Anyone who hand-edits config and has lost an hour to "Unexpected token } in JSON".
- Anyone who wants "the JSON in this commit must parse" in CI without pulling in a dependency tree.
- Anyone whose repo has hundreds of `.json` files and no one can say whether all of them are valid.

## How it differs from jsonlint / jq

jsonlint and jq validate a single file or a stream. This walks a tree and aggregates a single verdict,
and it also checks the manifest semantics above. For one file you do not need it; for a repository-wide
check it is cheaper than a loop.

## What it doesn't do

- No formatting and no auto-fix: it tells you the line and column and stops there.
- Not a JSON Schema validator: it does not judge types, ranges or required fields.
- It does not understand JSON5 / JSONC (comments, trailing commas) and will report them as errors.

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
