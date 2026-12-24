# Agent Marketplace

The Claude Code and Codex plugin marketplaces. [CONTRIBUTING.md](CONTRIBUTING.md) has the layout, the conventions and how versions are released.

## Dependency updates release cooldown

Update what we maintain as soon as a release is published; the [dependency security standard](https://github.com/wyrd-company/skills/blob/main/standards/references/dependency-security.md) exempts it from the 3-day release cooldown:

- npm packages under `@wyrd-company`
- [mnemonic](https://github.com/danielmarbach/mnemonic) (`@danielmarbach/mnemonic-mcp`), where one of us is a maintainer
- Releases taken directly from GitHub repositories owned by `wyrd-company`, `boblangley` or `TheLangleys`

Go by the name a package is published under, not the source repository it claims. Every other dependency still waits.
