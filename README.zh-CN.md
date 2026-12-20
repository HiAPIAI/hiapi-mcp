# HiAPI Remote MCP

[![HiAPI MCP 连接器在 Glama 的评分](https://glama.ai/mcp/connectors/ai.hiapi/mcp/badges/score.svg)](https://glama.ai/mcp/connectors/ai.hiapi/mcp)

[English](README.md) · 简体中文

[HiAPI](https://hiapi.ai/en/mcp-server) 官方 Remote MCP 接入仓。通过 Streamable HTTP 将 Claude Code、Codex、Cursor、Windsurf、VS Code 等 MCP 客户端接入 300+ 图像、视频、音频与大语言模型。

- **服务地址**：`https://mcp.hiapi.sh/mcp`（Streamable HTTP）
- **认证方式**：浏览器 OAuth 2.1 + PKCE（支持动态客户端注册），无需手动粘贴 API Key
- **消费上限**：浏览器授权页可为每个客户端单独设置消费上限（30 天有效，随时可在控制台撤销）

---

## 快速配置

### Claude Code

```bash
claude mcp add --scope user --transport http hiapi https://mcp.hiapi.sh/mcp
claude mcp login hiapi
```

也可使用本仓只读安全引导脚本（支持 `--dry-run` 预演）：

```bash
./install.sh --dry-run
./install.sh
```

运行 `claude mcp list` 确认状态为 `✔ Connected`。

### Codex CLI

```bash
codex mcp add hiapi --url https://mcp.hiapi.sh/mcp --oauth-client-id hiapi-codex
codex mcp login hiapi
```

运行 `codex mcp list` 确认 Auth 列显示 `OAuth`。

### Cursor

在 `~/.cursor/mcp.json` 中加入 `hiapi`：

```json
{
  "mcpServers": {
    "hiapi": {
      "url": "https://mcp.hiapi.sh/mcp"
    }
  }
}
```

随后在 Cursor 中打开 **Customize → MCPs → hiapi → Authenticate** 完成浏览器授权。

### Windsurf

在 `~/.codeium/windsurf/mcp_config.json` 中加入 `hiapi`：

```json
{
  "mcpServers": {
    "hiapi": {
      "serverUrl": "https://mcp.hiapi.sh/mcp"
    }
  }
}
```

保存后按 Windsurf 提示完成浏览器 OAuth 登录。

### VS Code

命令行添加：

```bash
code --add-mcp '{"name":"hiapi","type":"http","url":"https://mcp.hiapi.sh/mcp"}'
```

或写入 `.vscode/mcp.json`：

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

打开 `mcp.json`，点击 `hiapi` 上方的 **Start** 并完成浏览器授权。

---

## 零费用连通性验证

授权完成后，在客户端直接发一句：

> 调用 HiAPI 的 `get_balance` 检查连接，不要生成任何内容。

`get_balance` 为只读查询，不产生费用。后续图像、视频、音频与文本生成按实际用量计费，受该客户端授权上限约束。

## 安全与 OAuth 元数据

- **配置文件不落盘静态密钥**：凭据通过浏览器 OAuth 逐客户端签发。
- **单客户端消费上限**：授权时按客户端设置消费额度上限（为花费封顶，非赠送额度，30 天有效，可随时在 HiAPI 控制台撤销）。
- **OAuth 受保护资源元数据**：[`https://mcp.hiapi.sh/.well-known/oauth-protected-resource`](https://mcp.hiapi.sh/.well-known/oauth-protected-resource)
- **OAuth 授权服务器**：请使用受保护资源元数据中 `authorization_servers` 指定的地址。
- **HiAPI API 基础地址**：`https://api.hiapi.sh/v1`

## 相关链接

- **官方 MCP 文档**（含 20+ 客户端一键配置提示词）：[hiapi.ai/en/docs/agent/mcp](https://hiapi.ai/en/docs/agent/mcp)
- **HiAPI Agent Skills**：[HiAPIAI/hiapi-skills](https://github.com/HiAPIAI/hiapi-skills)
- **MCP Registry 元数据**：[`server.json`](server.json)

## 许可协议

[MIT](LICENSE)
