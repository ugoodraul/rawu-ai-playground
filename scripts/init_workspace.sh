#!/usr/bin/env bash
# RaWu AI-Playground workspace initializer (macOS / Linux)
# Strictly non-destructive and idempotent: creates missing folders/templates only.

set -euo pipefail

ROOT="${HOME}/AI"
LANG_MODE="en"
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --root) ROOT="$2"; shift 2 ;;
    --lang) LANG_MODE="$2"; shift 2 ;;
    -n|--dry-run) DRY_RUN=1; shift ;;
    -h|--help)
      echo "Usage: bash scripts/init_workspace.sh [--root <path>] [--lang en|zh] [--dry-run]"
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TPL_DIR="$(dirname "$SCRIPT_DIR")/templates"

ensure_dir() {
  local path="$1"
  if [[ -d "$path" ]]; then
    echo "[SKIP] Exists dir : $path"
  elif [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[PLAN] Create dir : $path"
  else
    mkdir -p "$path"
    echo "[MAKE] Created dir: $path"
  fi
}

ensure_copy() {
  local src="$1" dst="$2"
  if [[ -e "$dst" ]]; then
    echo "[SKIP] Exists file: $dst"
  elif [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[PLAN] Create file: $dst"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "[MAKE] Created file: $dst"
  fi
}

if [[ "$LANG_MODE" == "zh" ]]; then
  D_RULES="00_規則"; D_PROJ="專案池"; D_OSS="開源池"; D_ENV="模型與環境"; D_STAGE="暫存區"
  D_TPL="範本"; D_NEW="新專案範本"; D_RAW="原始素材"; D_WORK="過程"; D_SCRIPTS="腳本"; D_OUT="成品"
  F_ENTRY="入口.md"; F_NOTE="暫存小紙條範本.md"; F_DOC="說明.md"
  SRC_ENTRY="${TPL_DIR}/00_rules/入口_繁中.md"
  SRC_DOC="${TPL_DIR}/project/說明_繁中.md"
  SRC_STATE="${TPL_DIR}/project/STATE_繁中.md"
  SRC_NOTE="${TPL_DIR}/staging/小紙條_繁中.md"
else
  D_RULES="00_rules"; D_PROJ="projects"; D_OSS="opensource"; D_ENV="models_env"; D_STAGE="staging"
  D_TPL="templates"; D_NEW="new_project"; D_RAW="raw_assets"; D_WORK="work"; D_SCRIPTS="scripts"; D_OUT="output"
  F_ENTRY="ENTRY.md"; F_NOTE="STAGING_NOTE.md"; F_DOC="README.md"
  SRC_ENTRY="${TPL_DIR}/00_rules/ENTRY.md"
  SRC_DOC="${TPL_DIR}/project/README.md"
  SRC_STATE="${TPL_DIR}/project/STATE.md"
  SRC_NOTE="${TPL_DIR}/staging/NOTE.md"
fi

for d in \
  "${D_RULES}" \
  "${D_RULES}/${D_TPL}" \
  "${D_RULES}/${D_TPL}/${D_NEW}" \
  "${D_RULES}/${D_TPL}/${D_NEW}/${D_RAW}" \
  "${D_RULES}/${D_TPL}/${D_NEW}/${D_WORK}" \
  "${D_RULES}/${D_TPL}/${D_NEW}/${D_SCRIPTS}" \
  "${D_RULES}/${D_TPL}/${D_NEW}/${D_OUT}" \
  "${D_PROJ}" "${D_OSS}" "${D_ENV}" "${D_STAGE}"; do
  ensure_dir "${ROOT}/${d}"
done

ensure_copy "${SRC_ENTRY}" "${ROOT}/${D_RULES}/${F_ENTRY}"
ensure_copy "${SRC_DOC}" "${ROOT}/${D_RULES}/${D_TPL}/${D_NEW}/${F_DOC}"
ensure_copy "${SRC_STATE}" "${ROOT}/${D_RULES}/${D_TPL}/${D_NEW}/STATE.md"
ensure_copy "${SRC_NOTE}" "${ROOT}/${D_RULES}/${D_TPL}/${F_NOTE}"

echo ""
if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "[DRY-RUN] Preview complete. Zero files or folders were created or modified."
else
  echo "[PASS] RaWu AI-Playground skeleton ready at: ${ROOT} (non-destructive)."
fi
