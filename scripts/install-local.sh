#!/usr/bin/env bash
# Copies this plugin into Cursor's local plugin folder for testing.
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
target="${HOME}/.cursor/plugins/local/gosearch"

rm -rf "${target}"
mkdir -p "${target}"
cp -R \
  "${repo_root}/.cursor-plugin" \
  "${repo_root}/mcp.json" \
  "${repo_root}/assets" \
  "${repo_root}/rules" \
  "${repo_root}/skills" \
  "${repo_root}/commands" \
  "${repo_root}/README.md" \
  "${target}/"

echo "Installed to ${target}. In Cursor, run 'Developer: Reload Window'."
