#!/usr/bin/env bash
# Build the per-marketplace bundles from this repo into dist/.
#   dist/drylab-antigravity/  + .zip : Antigravity-only files (passes `agy plugin validate --strict`)
#   dist/drylab-openai.zip           : ChatGPT + Codex plugin upload (root plugin.json + mcp.json + skills + assets)
# Cursor and Claude use the repo itself (.cursor-plugin/, .claude-plugin/, .mcp.json, skills/, rules/).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist/drylab-antigravity/rules dist/drylab-openai
cp .antigravity-plugin/plugin.json dist/drylab-antigravity/plugin.json
cp mcp_config.json README.md LICENSE dist/drylab-antigravity/
cp -r assets skills dist/drylab-antigravity/
cp rules/AGENTS.md dist/drylab-antigravity/rules/AGENTS.md
cp plugin.json README.md LICENSE dist/drylab-openai/
# OpenAI needs the com.openai auth extension; Copilot/VS Code reject unknown fields in the root mcp.json.
cp openai/mcp.json dist/drylab-openai/mcp.json
cp -r assets skills dist/drylab-openai/
(cd dist && zip -qr drylab-antigravity.zip drylab-antigravity && cd drylab-openai && zip -qr ../drylab-openai.zip .)
if command -v agy >/dev/null; then agy plugin validate --strict dist/drylab-antigravity; fi
if command -v claude >/dev/null; then claude plugin validate .; fi
ls -la dist/*.zip
