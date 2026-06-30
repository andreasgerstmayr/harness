#!/bin/bash
set -eu

# Setup MCP servers
claude mcp get playwright &>/dev/null || claude mcp add playwright -- npx @playwright/mcp@latest --cdp-endpoint http://localhost:9222
claude mcp get atlassian &>/dev/null || claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/mcp

exec /home/agent/.local/bin/claude "$@"
