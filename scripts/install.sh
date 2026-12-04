#!/usr/bin/env bash
# 跨平台技能安装脚本：支持同步至 OpenAI Codex、Claude Code 与 Antigravity

set -euo pipefail

# 定位仓库根目录与技能源目录
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_SRC="${REPO_ROOT}/skills"

TARGET="all"
MODE="copy"

usage() {
  cat <<'EOF'
用法：./scripts/install.sh [--target openai|claude|antigravity|all] [--mode copy|link]

参数说明：
  --target  安装目标平台，默认 all
            openai      -> ~/.agents/skills
            claude      -> ~/.claude/skills
            antigravity -> ~/.gemini/config/skills
            all         -> 同时安装到上述三个目录
  --mode    安装方式，默认 copy（支持 copy 或 link 软链接）
  -h, --help 显示帮助信息
EOF
}

# 解析命令行参数
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --mode)
      MODE="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "未知参数：$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "${MODE}" != "copy" && "${MODE}" != "link" ]]; then
  echo "无效的 --mode 参数：${MODE}，仅支持 copy 或 link" >&2
  exit 1
fi

# 将仓库中所有包含 SKILL.md 的技能安装到指定目标目录
install_to_dir() {
  local dest_root="$1"
  local label="$2"
  mkdir -p "${dest_root}"

  for skill_dir in "${SKILLS_SRC}"/*; do
    [[ -d "${skill_dir}" && -f "${skill_dir}/SKILL.md" ]] || continue
    local skill_name
    skill_name="$(basename "${skill_dir}")"
    local dest_path="${dest_root}/${skill_name}"

    rm -rf "${dest_path}"
    if [[ "${MODE}" == "link" ]]; then
      ln -s "${skill_dir}" "${dest_path}"
    else
      cp -R "${skill_dir}" "${dest_path}"
    fi
    echo "[${label}] 已安装技能 ${skill_name} -> ${dest_path}（模式：${MODE}）"
  done
}

case "${TARGET}" in
  openai)
    install_to_dir "${HOME}/.agents/skills" "OpenAI Codex"
    ;;
  claude)
    install_to_dir "${HOME}/.claude/skills" "Claude Code"
    ;;
  antigravity)
    install_to_dir "${HOME}/.gemini/config/skills" "Antigravity"
    ;;
  all)
    install_to_dir "${HOME}/.agents/skills" "OpenAI Codex"
    install_to_dir "${HOME}/.claude/skills" "Claude Code"
    install_to_dir "${HOME}/.gemini/config/skills" "Antigravity"
    ;;
  *)
    echo "无效的 --target 参数：${TARGET}，仅支持 openai|claude|antigravity|all" >&2
    exit 1
    ;;
esac
