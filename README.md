# Agent Marketplace

Wyrd Company's coding harness plugin marketplaces, for Claude Code and Codex.

## Codex Marketplace

**Install:**

```bash
codex plugin marketplace add wyrd-company/agent-marketplace
```

### Plugins

- [async-claude-agentsdk-mcp](https://github.com/wyrd-company/async-claude-agentsdk-mcp): run Claude Agent SDK sessions as asynchronous Codex sub-agents with status, todo, and continuation tools.
- [git-operator](plugins/git-operator): keep each T3 Code thread's git commits attributed to the human operator it works for.

## Claude Marketplace

**Install:**

```bash
claude plugin marketplace add wyrd-company/agent-marketplace
```

### Plugins

- [async-codex-mcp](https://github.com/wyrd-company/async-codex-mcp): [`codex mcp-server`](https://developers.openai.com/codex/guides/agents-sdk) wrapped in async tools with Claude [channels](https://code.claude.com/docs/en/channels-reference) support.
- [git-operator](plugins/git-operator): keep each T3 Code thread's git commits attributed to the human operator it works for.
- [mnemonic](plugins/mnemonic): the [mnemonic](https://github.com/danielmarbach/mnemonic) memory MCP server, started under envconsul so its embedding key comes from Vault. Wyrd workspaces also run it in Codex, from system config.

See [Contributing to Agent Marketplace](CONTRIBUTING.md) for the repository layout, plugin conventions, and release units.
