#!/usr/bin/env bash
# Build the per-marketplace bundles from this repo into dist/.
#   dist/drylab-antigravity/  + .zip : Antigravity-only files (passes `agy plugin validate --strict`)
#   dist/drylab-openai.zip           : ChatGPT + Codex plugin upload (root plugin.json + mcp.json + assets)
# Cursor and Claude use the repo itself (.cursor-plugin/, .claude-plugin/, .mcp.json).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist/drylab-antigravity dist/drylab-openai
cp .antigravity-plugin/plugin.json dist/drylab-antigravity/plugin.json
cp mcp_config.json README.md dist/drylab-antigravity/
cp -r assets dist/drylab-antigravity/
cp plugin.json mcp.json README.md LICENSE dist/drylab-openai/
cp -r assets dist/drylab-openai/
(cd dist && zip -qr drylab-antigravity.zip drylab-antigravity && cd drylab-openai && zip -qr ../drylab-openai.zip .)
if command -v agy >/dev/null; then agy plugin validate --strict dist/drylab-antigravity; fi
ls -la dist/*.zip
