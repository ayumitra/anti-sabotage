#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="anti-sabotage"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${SCRIPT_DIR}/skills/${SKILL_NAME}"
ADAPTERS_DIR="${SCRIPT_DIR}/adapters"

SCOPE="project"
TARGET_DIR="$(pwd)"
PLATFORMS=()
WITH_RULES=false
UNINSTALL=false

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install the anti-sabotage ML/DL research skill across AI coding platforms.

Options:
  --platform <name>   Target platform (repeatable). Choices:
                        auto (default), all, agents, antigravity, claude,
                        cursor, codex, copilot, windsurf, cline, roo,
                        gemini, opencode
  --project [dir]     Install into a project directory (default: current dir)
  --global            Install into user-global config directories (~)
  --with-rules        Also install always-on rule adapters (e.g. Cursor .mdc)
  --uninstall         Remove installed anti-sabotage skill for target platforms
  -h, --help          Show this help message

Examples:
  ./install.sh                              # Auto-detect platforms in current repo
  ./install.sh --global --platform all      # Install globally for every platform
  ./install.sh --platform claude --platform cursor --with-rules
  ./install.sh --project /path/to/ml-repo --platform agents
  ./install.sh --global --platform all --uninstall
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --platform)
      [[ $# -ge 2 ]] || { echo "Error: --platform requires an argument" >&2; exit 1; }
      PLATFORMS+=("$2")
      shift 2
      ;;
    --project)
      SCOPE="project"
      if [[ $# -ge 2 && ! "$2" =~ ^- ]]; then
        TARGET_DIR="$2"
        shift 2
      else
        shift
      fi
      ;;
    --global)
      SCOPE="global"
      shift
      ;;
    --with-rules)
      WITH_RULES=true
      shift
      ;;
    --uninstall)
      UNINSTALL=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "${SKILL_SRC}/SKILL.md" ]]; then
  echo "Error: Could not find ${SKILL_SRC}/SKILL.md" >&2
  exit 1
fi

if [[ ${#PLATFORMS[@]} -eq 0 ]]; then
  PLATFORMS=("auto")
fi

ALL_PLATFORMS=(agents antigravity claude cursor codex copilot windsurf cline roo gemini opencode)

skill_dest_for() {
  local platform="$1"
  if [[ "$SCOPE" == "global" ]]; then
    case "$platform" in
      agents)      echo "${HOME}/.agents/skills/${SKILL_NAME}" ;;
      antigravity) echo "${HOME}/.gemini/config/skills/${SKILL_NAME}" ;;
      claude)      echo "${HOME}/.claude/skills/${SKILL_NAME}" ;;
      cursor)      echo "${HOME}/.cursor/skills/${SKILL_NAME}" ;;
      codex)       echo "${HOME}/.codex/skills/${SKILL_NAME}" ;;
      copilot)     echo "${HOME}/.copilot/skills/${SKILL_NAME}" ;;
      windsurf)    echo "${HOME}/.codeium/windsurf/skills/${SKILL_NAME}" ;;
      cline)       echo "${HOME}/.cline/skills/${SKILL_NAME}" ;;
      roo)         echo "${HOME}/.roo/skills/${SKILL_NAME}" ;;
      gemini)      echo "${HOME}/.gemini/skills/${SKILL_NAME}" ;;
      opencode)    echo "${HOME}/.config/opencode/skills/${SKILL_NAME}" ;;
      *) return 1 ;;
    esac
  else
    case "$platform" in
      agents)      echo "${TARGET_DIR}/.agents/skills/${SKILL_NAME}" ;;
      antigravity) echo "${TARGET_DIR}/.agents/skills/${SKILL_NAME}" ;;
      claude)      echo "${TARGET_DIR}/.claude/skills/${SKILL_NAME}" ;;
      cursor)      echo "${TARGET_DIR}/.cursor/skills/${SKILL_NAME}" ;;
      codex)       echo "${TARGET_DIR}/.codex/skills/${SKILL_NAME}" ;;
      copilot)     echo "${TARGET_DIR}/.github/skills/${SKILL_NAME}" ;;
      windsurf)    echo "${TARGET_DIR}/.windsurf/skills/${SKILL_NAME}" ;;
      cline)       echo "${TARGET_DIR}/.cline/skills/${SKILL_NAME}" ;;
      roo)         echo "${TARGET_DIR}/.roo/skills/${SKILL_NAME}" ;;
      gemini)      echo "${TARGET_DIR}/.gemini/skills/${SKILL_NAME}" ;;
      opencode)    echo "${TARGET_DIR}/.opencode/skills/${SKILL_NAME}" ;;
      *) return 1 ;;
    esac
  fi
}

detect_platforms() {
  local detected=("agents")
  local base="$TARGET_DIR"
  if [[ "$SCOPE" == "global" ]]; then
    [[ -d "${HOME}/.gemini/config" ]] && detected+=("antigravity")
    [[ -d "${HOME}/.claude" ]] && detected+=("claude")
    [[ -d "${HOME}/.cursor" ]] && detected+=("cursor")
    [[ -d "${HOME}/.codex" ]] && detected+=("codex")
    [[ -d "${HOME}/.copilot" ]] && detected+=("copilot")
    [[ -d "${HOME}/.codeium/windsurf" ]] && detected+=("windsurf")
    [[ -d "${HOME}/.cline" ]] && detected+=("cline")
    [[ -d "${HOME}/.roo" ]] && detected+=("roo")
    [[ -d "${HOME}/.gemini" ]] && detected+=("gemini")
    [[ -d "${HOME}/.config/opencode" ]] && detected+=("opencode")
  else
    [[ -d "${base}/.claude" ]] && detected+=("claude")
    [[ -d "${base}/.cursor" ]] && detected+=("cursor")
    [[ -d "${base}/.codex" ]] && detected+=("codex")
    [[ -d "${base}/.github" ]] && detected+=("copilot")
    [[ -d "${base}/.windsurf" ]] && detected+=("windsurf")
    [[ -d "${base}/.cline" ]] && detected+=("cline")
    [[ -d "${base}/.roo" ]] && detected+=("roo")
    [[ -d "${base}/.gemini" ]] && detected+=("gemini")
    [[ -d "${base}/.opencode" ]] && detected+=("opencode")
  fi
  printf '%s\n' "${detected[@]}"
}

RESOLVED_PLATFORMS=()
for p in "${PLATFORMS[@]}"; do
  case "$p" in
    all)
      RESOLVED_PLATFORMS+=("${ALL_PLATFORMS[@]}")
      ;;
    auto)
      while IFS= read -r dp; do
        RESOLVED_PLATFORMS+=("$dp")
      done < <(detect_platforms)
      ;;
    agents|antigravity|claude|cursor|codex|copilot|windsurf|cline|roo|gemini|opencode)
      RESOLVED_PLATFORMS+=("$p")
      ;;
    *)
      echo "Error: Unsupported platform '${p}'" >&2
      exit 1
      ;;
  esac
done

install_skill_to() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "${SKILL_SRC}" "$dest"
  echo "  [+] Installed skill -> ${dest}"
}

uninstall_skill_from() {
  local dest="$1"
  if [[ -d "$dest" ]]; then
    rm -rf "$dest"
    echo "  [-] Removed skill   -> ${dest}"
  else
    echo "  [=] Not present     -> ${dest}"
  fi
}

install_rules_for() {
  local platform="$1"
  if [[ "$SCOPE" == "project" && "$platform" == "cursor" ]]; then
    local rule_dir="${TARGET_DIR}/.cursor/rules"
    mkdir -p "$rule_dir"
    cp "${ADAPTERS_DIR}/cursor/${SKILL_NAME}.mdc" "${rule_dir}/${SKILL_NAME}.mdc"
    echo "  [+] Installed Cursor rule -> ${rule_dir}/${SKILL_NAME}.mdc"
  fi
}

uninstall_rules_for() {
  local platform="$1"
  if [[ "$SCOPE" == "project" && "$platform" == "cursor" ]]; then
    local rule_file="${TARGET_DIR}/.cursor/rules/${SKILL_NAME}.mdc"
    if [[ -f "$rule_file" ]]; then
      rm -f "$rule_file"
      echo "  [-] Removed Cursor rule   -> ${rule_file}"
    fi
  fi
}

echo "anti-sabotage (${SCOPE} scope)"
SEEN_DESTS=()

dest_already_seen() {
  local candidate="$1"
  local existing
  for existing in "${SEEN_DESTS[@]+"${SEEN_DESTS[@]}"}"; do
    if [[ "$existing" == "$candidate" ]]; then
      return 0
    fi
  done
  return 1
}

for platform in "${RESOLVED_PLATFORMS[@]}"; do
  dest="$(skill_dest_for "$platform")"
  if ! dest_already_seen "$dest"; then
    SEEN_DESTS+=("$dest")
    if [[ "$UNINSTALL" == true ]]; then
      uninstall_skill_from "$dest"
    else
      install_skill_to "$dest"
    fi
  fi

  if [[ "$WITH_RULES" == true ]]; then
    if [[ "$UNINSTALL" == true ]]; then
      uninstall_rules_for "$platform"
    else
      install_rules_for "$platform"
    fi
  fi
done

echo "Done."
