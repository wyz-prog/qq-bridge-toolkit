# git-guards

[![npm](https://img.shields.io/npm/v/git-guards.svg?label=npm)](https://www.npmjs.com/package/git-guards)

> 中文版说明见 [README.md](./README.md)

Five deterministic checks that run in the `pre-commit` hook, in one command. The exit code decides —
no human reads logs.

```bash
npx git-guards          # run all five against the staged changes
npx git-guards --help   # list what each gate looks at
```

## The five gates

| gate | what it refuses to let through |
|---|---|
| eol | mixed line endings; rewrites them to LF and re-adds the file |
| json | any staged `.json` that does not parse, reported with file and line |
| net-zero | new code with no matching removal or explicit justification |
| change-risk | a change with no stated why/how a reviewer can click through |
| file-cap | a file that grew past its size budget |

## Who it's for

- Small teams without CI for every rule, who still want the obvious mistakes stopped locally.
- Anyone whose history contains "fix line endings" commits.
- Anyone who has argued with a reviewer about why a 900-line function appeared.

## Output

**The tool currently prints in Chinese.** An English output mode is on the roadmap — it will land
before this project goes after an international audience. The verdicts are exit codes, so automation
never depends on the language.

- 0 — clean
- 1 — at least one gate rejected something
- 2 — could not determine (usually: no staged changes, or not a git repo)

## How it differs from husky / lint-staged

husky decides *when* to run, lint-staged decides *which files* to pick. Neither decides what counts
as a failure — that is what this package does. Typical wiring: run `npx git-guards` inside husky's
`pre-commit`.

## The rest of the suite

Six zero-config gates, each usable on its own: `privacy-scan`, `coverage-ratchet`, `test-teeth`,
`json-parse-gate`, `spawn-safety`. They compose but none requires the others.

MIT licensed.
