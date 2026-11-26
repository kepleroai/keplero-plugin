#!/bin/sh
# Builds the ZIP of the Claude plugin (the claude/ folder: .claude-plugin,
# .mcp.json, skills, assets, README, LICENSE) from the committed files only,
# with the plugin at the root of the archive.
set -eu
cd "$(dirname "$0")/.."
version=$(node -p 'require("./claude/.claude-plugin/plugin.json").version')
output="$PWD/dist/keplero-claude-plugin-${version}.zip"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
git archive HEAD:claude | tar -x -C "$stage"
mkdir -p dist
rm -f "$output"
(cd "$stage" && zip -qrX "$output" .claude-plugin .mcp.json skills assets README.md LICENSE)
echo "$output"
