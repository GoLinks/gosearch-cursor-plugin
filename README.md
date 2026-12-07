# GoSearch for Cursor

A Cursor plugin that connects agents to [GoSearch](https://www.gosearch.ai) through the hosted GoSearch MCP server. Agents can search your company's knowledge (Drive, Confluence, Slack, Jira, GitHub, and other connected apps) and get cited answers from GoAI while they work.

## Install

Install the GoSearch plugin from the [Cursor Marketplace](https://cursor.com/marketplace).

To install it manually, copy this repository's contents into `~/.cursor/plugins/local/gosearch/` and run **Developer: Reload Window**. Cursor skips symlinks that point outside that folder, so copy the files rather than linking them.

The first time the GoSearch MCP server connects, Cursor opens the GoSearch sign-in page.

## What's included

| Component | Path | Purpose |
| --- | --- | --- |
| MCP server | `mcp.json` | Hosted GoSearch MCP server at `https://mcp.gosearch.ai/mcp` (OAuth) |
| Rule | `rules/gosearch.mdc` | Tells the agent when to reach for GoSearch and how to cite results |
| Skill | `skills/gosearch-research/` | Gathers internal context (tickets, docs, decisions) before a code change |
| Command | `commands/gosearch.md` | `/gosearch <question>`: search and answer with sources |

## MCP

The plugin connects to the hosted GoSearch MCP server at `https://mcp.gosearch.ai/mcp`. The config is in [`mcp.json`](mcp.json). Auth is OAuth (authorization code with PKCE) against GoSearch, so there's no API key to configure.

### Tools

| Tool | Description |
| --- | --- |
| `search` | Search GoSearch. Optional `service` filter (for example `jira`, `slack`, `google-drive`). Returns up to 10 results. |
| `goai_response` | Ask GoAI for a synthesized answer with numbered citations. |

The hosted server is the source of truth for tool names and schemas. Server code: [GoLinks/gosearch-mcp](https://github.com/GoLinks/gosearch-mcp).

## Before you connect

You need a GoSearch account in a workspace that has GoSearch enabled. Every tool call runs as the user who signed in, and results never exceed that user's permissions.

## License

[MIT](LICENSE)
