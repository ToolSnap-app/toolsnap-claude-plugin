# ToolSnap Claude Code plugin

Connects Claude Code to the [ToolSnap MCP](https://mcp.toolsnap.app) server in one step: 38
deterministic web/data microtools (35 free, no account) for page extraction, PDF/CSV/JSON
querying, SEO metadata, feeds/sitemaps, link checking, and more.

## Install

```
/plugin marketplace add icosaedro-git/toolsnap-claude-plugin
/plugin install toolsnap
```

That's it — Claude Code now has a direct HTTP connection to `https://mcp.toolsnap.app/mcp`
(no local process, no `mcp-remote`) plus the `toolsnap` skill, which tells Claude when to
reach for these tools instead of raw fetch.

## What's included

- **`.mcp.json`** — registers the `toolsnap` MCP server (streamable HTTP, direct URL).
- **`skills/toolsnap/SKILL.md`** — vendored copy of the skill from the main
  [toolsnap-mcp](https://github.com/icosaedro-git/toolsnap-mcp) repo (source of truth). Kept in
  sync with `scripts/sync-skill.sh`.

## Paid tools

3 of the 38 tools (`screenshot_url`, `keyword_research`, `remove_background`) have real
per-call costs and require payment — either a ToolSnap API key (credits bought with a card at
[mcp.toolsnap.app/checkout](https://mcp.toolsnap.app/checkout)) or a funded crypto wallet
(x402/USDC on Base). See [mcp.toolsnap.app/docs](https://mcp.toolsnap.app/docs) for both paths.
The 35 free tools need neither.

## Updating the vendored skill

```
./scripts/sync-skill.sh
```

Pulls the latest `skills/toolsnap/SKILL.md` from `toolsnap-mcp@main` and overwrites the local
copy. Run this before bumping `version` in `.claude-plugin/plugin.json` and tagging a release.

## Links

- Full docs: <https://mcp.toolsnap.app/docs>
- Main server repo: <https://github.com/icosaedro-git/toolsnap-mcp>
- Pricing: <https://mcp.toolsnap.app/pricing>

## License

MIT
