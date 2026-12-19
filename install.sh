#!/usr/bin/env bash
set -euo pipefail

MCP_NAME="hiapi"
MCP_URL="https://mcp.hiapi.sh/mcp"
ADD_CMD=(claude mcp add --scope user --transport http "${MCP_NAME}" "${MCP_URL}")
LOGIN_CMD=(claude mcp login "${MCP_NAME}")

DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run] [--help]

Safely register HiAPI Remote MCP in Claude Code using OAuth (no API keys stored,
and existing MCP servers in your config are preserved).

Options:
  --dry-run   Print the exact commands without executing them
  -h, --help  Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Error: unknown option: %s\n\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

HAS_CLAUDE=0
if command -v claude >/dev/null 2>&1; then
  HAS_CLAUDE=1
fi

if [[ "${DRY_RUN}" -eq 1 ]]; then
  echo "[dry-run] Mode: preview only (no files or MCP configs will be modified)"
  if [[ "${HAS_CLAUDE}" -eq 1 ]]; then
    echo "[dry-run] Detected claude CLI: $(command -v claude)"
  else
    echo "[dry-run] claude CLI not found on PATH (install Claude Code before running without --dry-run)"
  fi
  echo "[dry-run] Step 1 (register remote MCP server):"
  printf '  %s\n' "${ADD_CMD[*]}"
  echo "[dry-run] Step 2 (complete browser OAuth login & set per-client spending cap):"
  printf '  %s\n' "${LOGIN_CMD[*]}"
  exit 0
fi

if [[ "${HAS_CLAUDE}" -ne 1 ]]; then
  echo "Error: 'claude' CLI was not found on PATH." >&2
  echo "Install Claude Code first, then run:" >&2
  printf '  %s\n' "${ADD_CMD[*]}" >&2
  printf '  %s\n' "${LOGIN_CMD[*]}" >&2
  exit 1
fi

echo "Registering HiAPI Remote MCP server in Claude Code (user scope)..."
echo "Running: ${ADD_CMD[*]}"
"${ADD_CMD[@]}"

echo ""
echo "Next step: sign in via browser OAuth and set a per-client spending cap:"
printf '  %s\n' "${LOGIN_CMD[*]}"
echo ""
echo "Then verify connection with:"
echo "  claude mcp list"
