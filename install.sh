#!/usr/bin/env bash
set -euo pipefail

# Northline Systems — Agent Skills Lite Local Installer
# Copies selected or all Lite skills into .claude/skills/ or .cursor/rules/

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
TARGET="claude"
DEST_ROOT="$(pwd)"
SELECTED=()

ALL_SKILLS=(
  "vibe-shield"
  "slop-gate"
  "ui-slop-gate"
  "mcp-security-check"
  "stack-sentinel"
  "guardrail-hooks"
  "crew-gate"
  "n8n-flow-lint"
)

usage() {
  cat <<EOF
Usage: ./install.sh [OPTIONS] [skill-name ...]

Options:
  --target <claude|cursor|codex>  Destination format (default: claude)
  --dir <path>                    Project root directory (default: current directory)
  --list                          List available Lite skills
  -h, --help                      Show this help

Examples:
  ./install.sh
  ./install.sh --target claude vibe-shield slop-gate
  ./install.sh --target cursor --dir /path/to/repo ui-slop-gate
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --dir)
      DEST_ROOT="${2:-}"
      shift 2
      ;;
    --list)
      printf '%s\n' "${ALL_SKILLS[@]}"
      exit 0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      SELECTED+=("$1")
      shift
      ;;
  esac
done

if [[ ${#SELECTED[@]} -eq 0 ]]; then
  SELECTED=("${ALL_SKILLS[@]}")
fi

if [[ ! -d "$DEST_ROOT" ]]; then
  echo "Destination directory does not exist: $DEST_ROOT" >&2
  exit 1
fi

install_one() {
  local skill="$1"
  local src="${SKILLS_SRC}/${skill}/SKILL.md"
  if [[ ! -f "$src" ]]; then
    echo "Unknown skill: $skill" >&2
    exit 1
  fi

  case "$TARGET" in
    claude)
      local out_dir="${DEST_ROOT}/.claude/skills/${skill}"
      mkdir -p "$out_dir"
      cp "$src" "${out_dir}/SKILL.md"
      echo "Installed ${skill} -> ${out_dir}/SKILL.md"
      ;;
    cursor)
      local out_dir="${DEST_ROOT}/.cursor/rules"
      mkdir -p "$out_dir"
      cp "$src" "${out_dir}/northline-${skill}.mdc"
      echo "Installed ${skill} -> ${out_dir}/northline-${skill}.mdc"
      ;;
    codex)
      local out_dir="${DEST_ROOT}/.codex/skills/${skill}"
      mkdir -p "$out_dir"
      cp "$src" "${out_dir}/SKILL.md"
      echo "Installed ${skill} -> ${out_dir}/SKILL.md"
      ;;
    *)
      echo "Unsupported target: $TARGET (use claude, cursor, or codex)" >&2
      exit 1
      ;;
  esac
}

for s in "${SELECTED[@]}"; do
  install_one "$s"
done

echo "Done. Installed ${#SELECTED[@]} Northline Lite skill(s) for target '${TARGET}'."
