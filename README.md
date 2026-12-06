# Agent Marketplace

Wyrd Company's coding harness plugin marketplaces, for Claude Code and Codex.

## Codex Marketplace

**Install:**

```bash
codex plugin marketplace add wyrd-company/agent-marketplace
```

### Plugins

- [git-operator](plugins/git-operator): keep each T3 Code thread's git commits attributed to the human operator it works for.

## Claude Marketplace

**Install:**

```bash
claude plugin marketplace add wyrd-company/agent-marketplace
```

### Plugins

- [git-operator](plugins/git-operator): keep each T3 Code thread's git commits attributed to the human operator it works for.
- [mnemonic](plugins/mnemonic): the [mnemonic](https://github.com/danielmarbach/mnemonic) memory MCP server, started under envconsul so its embedding key comes from Vault. Wyrd workspaces also run it in Codex, from system config.

See [Contributing to Agent Marketplace](CONTRIBUTING.md) for the repository layout, plugin conventions, and release units.
