# git-operator

A session-start hook for Claude Code and Codex in shared Wyrd workspaces. It tells the agent which human operator its T3 Code thread commits as, or how to register one: with a Kynes token that it was given, or by asking the user. Plain `git`, scripts and hooks then commit and push as the right person. A thread that no person started may hold a Kynes token that lets it commit as its agent's own bot; the hook then repeats what the token says instead.

The registration lives in the workspace git shim and `git operator` command from [workspace-dotfiles](https://github.com/wyrd-company/workspace-dotfiles). This plugin only puts the registration in front of the agent at the start of a session, after a resume and after a compaction. It prints nothing outside a T3 Code thread, or where `git operator` is not installed.

## Install

Claude Code:

```bash
claude plugin marketplace add wyrd-company/agent-marketplace
claude plugin install git-operator@wyrd-company
```

Codex:

```bash
codex plugin marketplace add wyrd-company/agent-marketplace
codex plugin add git-operator@wyrd-company
```

Codex does not run a plugin's hooks until you review and trust them, and it skips untrusted hooks without a message. Trust the `git-operator` hook after installing it, and again after an update that changes the script.

## Provides

| Element | Harnesses | What it does |
| --- | --- | --- |
| `SessionStart` hook | Claude Code, Codex | Adds the thread's operator, its bot with what its Kynes token says, or the instruction to register an operator, to the model's context. |

## Layout

One folder serves every harness: each harness has its own manifest, and the hook and script are shared.

```text
git-operator/
├── .claude-plugin/plugin.json   # Claude Code
├── .codex-plugin/plugin.json    # Codex
├── hooks/hooks.json             # SessionStart, same format in both harnesses
└── scripts/session-start.sh     # the logic
```
