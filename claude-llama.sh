#!/usr/bin/env zsh
# Launch Claude Code against the local llama-server (see serve-llama.sh).
# Usage: ./claude-llama.sh [extra claude args...]
#   LEAN=1 ./claude-llama.sh   -> minimal prompt (--bare, 4 tools); faster, fewer features
#
# ~/.claude/settings.json sets Bedrock + model env vars that override anything
# exported here, so this launcher uses its own Claude home (~/.claude-llama:
# settings, sessions, plugins; CLAUDE.md is symlinked from ~/.claude) and
# unsets any inherited Bedrock/model variables.
export CLAUDE_CONFIG_DIR="$HOME/.claude-llama"
unset CLAUDE_CODE_USE_BEDROCK ANTHROPIC_MODEL ANTHROPIC_DEFAULT_SONNET_MODEL \
      ANTHROPIC_DEFAULT_OPUS_MODEL ANTHROPIC_DEFAULT_HAIKU_MODEL \
      CLAUDE_CODE_SUBAGENT_MODEL AWS_PROFILE AWS_REGION

export ANTHROPIC_BASE_URL=http://127.0.0.1:9931
export ANTHROPIC_AUTH_TOKEN=local
export ANTHROPIC_API_KEY=""
# One local model for every role (main, subagents, "sonnet/opus/haiku" aliases).
export ANTHROPIC_MODEL=qwen3-coder
export ANTHROPIC_DEFAULT_SONNET_MODEL=qwen3-coder
export ANTHROPIC_DEFAULT_OPUS_MODEL=qwen3-coder
export ANTHROPIC_DEFAULT_HAIKU_MODEL=qwen3-coder
export CLAUDE_CODE_SUBAGENT_MODEL=qwen3-coder
export CLAUDE_CODE_ENABLE_TELEMETRY=0
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
# Claude Code treats anything below 100k as 100k, so keep the server ctx >= 100k.
export CLAUDE_CODE_AUTO_COMPACT_WINDOW=100000

if [[ -n "$LEAN" ]]; then
  exec claude --bare --model qwen3-coder \
    --tools "Bash,Read,Edit,Write" \
    --disable-slash-commands --strict-mcp-config --no-session-persistence \
    --system-prompt "You are a concise coding assistant. Use tools when needed." \
    "$@"
fi
# Playwright MCP so the model can drive a browser to check what it implemented.
# Passed per launch (this script uses its own CLAUDE_CONFIG_DIR, so servers added
# to ~/.claude.json are not visible here). Skipped in LEAN mode to keep the prompt small.
PLAYWRIGHT_MCP='{"mcpServers":{"playwright":{"command":"npx","args":["@playwright/mcp@latest"]}}}'
exec claude --model qwen3-coder --mcp-config "$PLAYWRIGHT_MCP" "$@"
