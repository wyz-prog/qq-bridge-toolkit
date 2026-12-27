# privacy-scan

[![npm](https://img.shields.io/npm/v/privacy-scan.svg?label=npm)](https://www.npmjs.com/package/privacy-scan)
[![CI](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/wyz-prog/qq-bridge-toolkit/actions/workflows/ci.yml)

> 中文版说明见 [README.md](./README.md)

Scan a repository for **your own** personal data before it reaches a remote — your username, your home
directory, group numbers, and anything shaped like a credential. Zero configuration: the rules are
inferred from the machine it runs on, so there is no rules file to write and no CI to set up.

![demo](https://github.com/wyz-prog/qq-bridge-toolkit/raw/main/packages/privacy-scan/demo.svg)

*Real output (messages are in Chinese — see "Output language" below).*

## Who it's for

- People who publish repositories on GitHub without a security team behind them.
- Anyone who pasted a home-directory path into a README or a config file while recording a demo.
- Anyone who left a group number as a placeholder in sample code and forgot to replace it.
- Anyone who copied a `curl` command with a live token into a doc while debugging.

## Usage

```bash
npx privacy-scan                        # scan every tracked file
npx privacy-scan --staged               # only this commit's staged changes (what a pre-commit hook wants)
npx privacy-scan --root=some/dir        # scan a different directory
npx privacy-scan --baseline=.scan-base  # let existing hits through, block only new ones
```

Exit code 0 means clean, 1 means hits, 2 means it could not get a file list (usually: not a git repo).

## Output language

**The tool currently prints in Chinese.** An English output mode is on the roadmap — it will land
before this project goes after an international audience. The verdicts are exit codes, so automation
never depends on the language.

The scan itself is language-agnostic — it looks at file contents, not at your code's syntax.

## What it catches

| kind | example |
|---|---|
| this machine's username | `%USERPROFILE%\...` showing up in a file |
| this machine's home directory | `$HOME/...` written into a config or README |
| group / chat numbers | a QQ group id left in a sample |
| credential-shaped strings | `api_key=...`, `Bearer eyJ...` |

Rules are derived from the running environment, so it recognises *this* machine's identifiers
without you telling it what they are. It never uploads anything and does no encryption — it reads
files locally and prints a verdict.

## How it differs from gitleaks / truffleHog

gitleaks and truffleHog guard **company secrets** — access keys, private keys, tokens. They need a
rules file, a CI integration, and a working knowledge of their config syntax.

privacy-scan guards **your own information** — your username, your home directory, your group
numbers. Zero config, and it knows *your* machine out of the box.

These are two different problems. The first stops company assets leaking. The second stops you
doxxing yourself. Use either, or both — nothing here conflicts with a secrets scanner.

## What it doesn't do

- It is not a replacement for gitleaks / truffleHog. It covers personal data and common credential
  shapes, not every secret format in existence.
- It uploads nothing and encrypts nothing. Every decision is made locally.

## The rest of the suite

Six zero-config gates, each usable on its own:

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
