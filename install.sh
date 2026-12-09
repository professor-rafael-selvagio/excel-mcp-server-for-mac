#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.gemini/config/plugins/excel"

mkdir -p "${TARGET_DIR}/assets" "${TARGET_DIR}/skills/excel-mcp"

cp "${SCRIPT_DIR}/plugin.json" "${TARGET_DIR}/plugin.json"
cp "${SCRIPT_DIR}/mcp_config.json" "${TARGET_DIR}/mcp_config.json"
cp "${SCRIPT_DIR}/README.md" "${TARGET_DIR}/README.md"
cp "${SCRIPT_DIR}/assets/logo.svg" "${TARGET_DIR}/assets/logo.svg"
cp "${SCRIPT_DIR}/skills/excel-mcp/SKILL.md" "${TARGET_DIR}/skills/excel-mcp/SKILL.md"

echo "Plugin Excel instalado com sucesso em: ${TARGET_DIR}"
echo "Reinicie ou envie uma nova mensagem no Antigravity para carregar as ferramentas."
