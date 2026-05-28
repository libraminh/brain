#!/bin/bash
# Setup MCP filesystem config for Claude Desktop
# Run once from your Mac terminal:
#   bash ~/Projects/personal-brain/Brain/00-Meta/setup-mcp.sh

CONFIG_DIR="$HOME/Library/Application Support/Claude"
CONFIG_FILE="$CONFIG_DIR/claude_desktop_config.json"
VAULT_PATH="$HOME/Projects/personal-brain/Brain"

mkdir -p "$CONFIG_DIR"

# If config already exists, merge — otherwise create fresh
if [ -f "$CONFIG_FILE" ]; then
  echo "⚠️  Existing config found at $CONFIG_FILE"
  echo "Backing up to ${CONFIG_FILE}.bak"
  cp "$CONFIG_FILE" "${CONFIG_FILE}.bak"

  # Use Python to merge the mcpServers key
  python3 - <<PYEOF
import json, sys

with open('$CONFIG_FILE', 'r') as f:
    config = json.load(f)

config.setdefault('mcpServers', {})
config['mcpServers']['filesystem-brain'] = {
    "command": "npx",
    "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "$VAULT_PATH"
    ]
}

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2)

print("✅ Merged mcpServers.filesystem-brain into existing config")
PYEOF

else
  # Create fresh config
  cat > "$CONFIG_FILE" << JSON
{
  "mcpServers": {
    "filesystem-brain": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "$VAULT_PATH"
      ]
    }
  }
}
JSON
  echo "✅ Created new config at $CONFIG_FILE"
fi

echo ""
echo "📄 Current config:"
cat "$CONFIG_FILE"
echo ""
echo "🔄 Restart Claude Desktop to apply changes."
echo "   Then in any Claude chat you can say: 'read the file Brain/00-Meta/Conventions.md'"
