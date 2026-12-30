# ToolSnap Claude Code plugin

Connects Claude Code to the [ToolSnap MCP](https://mcp.toolsnap.app) server in one step: 50
web/data microtools (36 free, no account) for page extraction, PDF/CSV/JSON querying, SEO
metadata, feeds/sitemaps, link checking, and more.

## Install

```
/plugin marketplace add ToolSnap-app/toolsnap-claude-plugin
/plugin install toolsnap@toolsnap-marketplace
```

That's it. Claude Code now has a direct HTTP connection to `https://mcp.toolsnap.app/mcp`
(no local process, no `mcp-remote`) plus the `toolsnap` skill, which tells Claude when to
reach for these tools instead of raw fetch.

`tools/list` shows a curated core of 17 tools. The rest of the catalog is one call away
through `tool_catalog` and `use_tool`.

## What's included

- **`.mcp.json`**: registers the `toolsnap` MCP server (streamable HTTP, direct URL).
- **`local/`**: the `toolsnap-local` plugin (see below).
- **`skills/toolsnap/SKILL.md`** (and the same file in `local/`): vendored copy of the skill from the main
  [toolsnap-mcp](https://github.com/ToolSnap-app/toolsnap-mcp) repo (source of truth). Kept in
  sync with `scripts/sync-skill.sh`.

## Files on your machine: `toolsnap-local`

The `toolsnap` plugin connects to a remote server, which cannot see your disk. To work with
local PDFs, scans, Word and Excel files, CSVs and folders of documents, install `toolsnap-local` **instead**:

```
/plugin marketplace add ToolSnap-app/toolsnap-claude-plugin
/plugin install toolsnap-local@toolsnap-marketplace
```

One install brings two things: the local companion (the
[`toolsnap`](https://www.npmjs.com/package/toolsnap) package on npm, at the version this plugin
was tested with; Node.js 20 or later) and the `toolsnap` skill, which tells Claude how to use it.
The companion reads files by path inside the project folder and forwards every other tool to the
server, so you do not need the `toolsnap` plugin too. If you have it, uninstall it first:

```
/plugin uninstall toolsnap@toolsnap-marketplace
```

To read scanned PDFs, download the OCR engine once (about 47 MB, 13 MB kept):

```bash
npx -y toolsnap@0.5.1 ocr install
```

**What leaves your machine.** Online is the default: an agent that can read local files and also
ask the server to fetch a URL could put what it read into that URL, and `doc_find`, `doc_ask` and
`doc_extract` with a local `path` send the document's text to the server (never the file). For
sensitive data, do not use this plugin: add the companion by hand with `--offline`, which has no
network connection of any kind.

```bash
claude mcp add toolsnap -- npx -y toolsnap@0.5.1 --offline
```

Folders, limits and other options:
[`local/README.md`](https://github.com/ToolSnap-app/toolsnap-mcp/blob/main/local/README.md).

## Paid tools

14 of the 50 tools cost money per call: rendered pages and screenshots (`screenshot_url`,
`fetch_rendered`), `keyword_research`, `remove_background`, AI media (`image_generate`,
`image_upscale`, `audio_transcribe`, `text_to_speech`, `video_generate`), large-file queries
(`csv_query_xl`, `json_query_xl`) and AI document tools (`doc_find`, `doc_ask`,
`doc_extract`). Pay with a ToolSnap API key (credits bought with a card at
[mcp.toolsnap.app/checkout](https://mcp.toolsnap.app/checkout)) or with USDC on Base (x402);
the AI document tools are charged only to a balance. See
[mcp.toolsnap.app/docs](https://mcp.toolsnap.app/docs) for both paths, and call the free
`pricing` tool for current prices. The 36 free tools need neither.

## Updating the plugin

The skill tells you when a newer version exists and asks before changing anything. To update:

```
claude plugin marketplace update toolsnap-marketplace
claude plugin update toolsnap@toolsnap-marketplace        # or toolsnap-local@toolsnap-marketplace
```

## Updating the vendored skill

```
./scripts/sync-skill.sh
```

Pulls the latest `skills/toolsnap/SKILL.md` from `toolsnap-mcp@main` and overwrites both
copies. Run this before bumping `version` in both `plugin.json` files and tagging a release.
`toolsnap-local` pins the npm version of the companion in `local/.mcp.json`: raise it there and
in this README after each npm release.

## Links

- Full docs: <https://mcp.toolsnap.app/docs>
- Main server repo: <https://github.com/ToolSnap-app/toolsnap-mcp>
- Pricing: <https://mcp.toolsnap.app/pricing>

## License

MIT
