# HiAPI Remote MCP

[![HiAPI MCP connector score on Glama](https://glama.ai/mcp/connectors/ai.hiapi/mcp/badges/score.svg)](https://glama.ai/mcp/connectors/ai.hiapi/mcp)

English · [简体中文](README.zh-CN.md)

Official Remote MCP setup for [HiAPI](https://hiapi.ai/en/mcp-server). Connect Claude Code, Codex, Cursor, Windsurf, VS Code, and other MCP clients to 150+ image, video, audio, and LLM models over Streamable HTTP.

- **Endpoint**: `https://mcp.hiapi.sh/mcp` (Streamable HTTP)
- **Authentication**: Browser OAuth 2.1 + PKCE with Dynamic Client Registration — no manual API key pasting
- **Spending control**: Set a per-client spending cap on the browser approval screen (30-day quota, revocable anytime)

---

## Quick Setup

### Claude Code

```bash
claude mcp add --scope user --transport http hiapi https://mcp.hiapi.sh/mcp
claude mcp login hiapi
```

Optional guided helper (preview first with `--dry-run`):

```bash
./install.sh --dry-run
./install.sh
```

Verify with `claude mcp list` (`✔ Connected`).

### Codex CLI

```bash
codex mcp add hiapi --url https://mcp.hiapi.sh/mcp --oauth-client-id hiapi-codex
codex mcp login hiapi
```

Verify with `codex mcp list` (Auth column shows `OAuth`).

### Cursor

Add `hiapi` to `~/.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "hiapi": {
      "url": "https://mcp.hiapi.sh/mcp"
    }
  }
}
```

Then sign in via **Customize → MCPs → hiapi → Authenticate**.

### Windsurf

Add `hiapi` to `~/.codeium/windsurf/mcp_config.json`:

```json
{
  "mcpServers": {
    "hiapi": {
      "serverUrl": "https://mcp.hiapi.sh/mcp"
    }
  }
}
```

Then approve OAuth sign-in when prompted by Windsurf.

### VS Code

Add via CLI:

```bash
code --add-mcp '{"name":"hiapi","type":"http","url":"https://mcp.hiapi.sh/mcp"}'
```

Or add to `.vscode/mcp.json`:

```json
{
  "servers": {
    "hiapi": {
      "type": "http",
      "url": "https://mcp.hiapi.sh/mcp"
    }
  }
}
```

Open `mcp.json`, click **Start** above `hiapi`, and complete browser OAuth sign-in.

---

## Verify Without Spending Credits

After browser approval, ask your client:

> Call HiAPI's `get_balance` to check the connection. Do not generate anything.

`get_balance` is read-only and costs nothing. Generation tools (image, video, audio, text) are billed per usage under the spending cap you selected for that client.

## Security & OAuth Metadata

- **No static keys in config files**: Tokens are issued per client through browser OAuth approval.
- **Per-client spending cap**: Each connected client gets its own quota cap on the approval page (not free credit; lasts 30 days and can be revoked in the HiAPI console).
- **Protected Resource Metadata**: [`https://mcp.hiapi.sh/.well-known/oauth-protected-resource`](https://mcp.hiapi.sh/.well-known/oauth-protected-resource)
- **OAuth authorization server**: Use the `authorization_servers` entry in the protected resource metadata.
- **HiAPI API base URL**: `https://api.hiapi.sh/v1`

## Links

- **Official MCP Docs** (one-click prompts for 20+ clients): [hiapi.ai/en/docs/agent/mcp](https://hiapi.ai/en/docs/agent/mcp)
- **HiAPI Agent Skills**: [HiAPIAI/hiapi-skills](https://github.com/HiAPIAI/hiapi-skills)
- **MCP Registry Metadata**: [`server.json`](server.json)

## License

[MIT](LICENSE)
