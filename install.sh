#!/usr/bin/env bash
# Install miro-skills skill folders into Claude Code, Codex/agents, and Gemini CLI.
# Usage:
#   ./install.sh [--target claude|agents|gemini|all] [--skills all|<name,...>] [--with-pstack] [--force] [--dry-run]
#   curl -fsSL https://raw.githubusercontent.com/mirror29/miro-skills/main/install.sh | bash -s -- --target all

set -euo pipefail

REPO_URL="https://github.com/mirror29/miro-skills.git"
TARGET="all"
SKILLS_ARG="all"
WITH_PSTACK=0
FORCE=0
DRY_RUN=0
CLONED_DIR=""

usage() {
  cat <<'EOF'
Install miro-skills into local Agent Skills directories.

  ./install.sh [--target claude|agents|gemini|all] [--skills all|<name,...>] [--with-pstack] [--force] [--dry-run]

Targets:
  claude   ~/.claude/skills/<skill-name>/
  agents   ~/.agents/skills/<skill-name>/     Codex; Gemini CLI also reads this alias
  gemini   ~/.gemini/skills/<skill-name>/
  all      all three directories (default)

--skills all            the eight root skills (default)
--skills name,name      only those skill names
--with-pstack           also install the 60 adapted pstack skills
--force                 replace an existing destination folder
--dry-run               print actions without copying

Without --force, an existing destination is left unchanged and the skill is skipped.
pstack skills are copied from pstack-claude-code/skills/, the Claude Code adapted tree.
EOF
}

die() {
  echo "install.sh: $*" >&2
  exit 1
}

while [ $# -gt 0 ]; do
  case "$1" in
    --target)
      [ $# -ge 2 ] || die "--target needs a value"
      TARGET="$2"
      shift 2
      ;;
    --skills)
      [ $# -ge 2 ] || die "--skills needs a value"
      SKILLS_ARG="$2"
      shift 2
      ;;
    --with-pstack)
      WITH_PSTACK=1
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      die "unknown argument: $1"
      ;;
  esac
done

case "$TARGET" in
  claude|agents|gemini|all) ;;
  *) die "--target must be claude, agents, gemini, or all" ;;
esac

script_dir() {
  local src="${BASH_SOURCE[0]:-}"
  if [ -n "$src" ] && [ -f "$src" ]; then
    (cd "$(dirname "$src")" && pwd)
  fi
}

ROOT="$(script_dir || true)"
if [ -z "${ROOT}" ] || [ ! -f "$ROOT/ai-daily-brief/SKILL.md" ]; then
  command -v git >/dev/null 2>&1 || die "git is required to download miro-skills"
  CLONED_DIR="$(mktemp -d "${TMPDIR:-/tmp}/miro-skills.XXXXXX")"
  echo "Cloning $REPO_URL"
  git clone --depth 1 "$REPO_URL" "$CLONED_DIR/repo"
  ROOT="$CLONED_DIR/repo"
fi

cleanup() {
  if [ -n "$CLONED_DIR" ]; then
    rm -rf "$CLONED_DIR"
  fi
}
trap cleanup EXIT

# Root skills live in <repo>/<name>/SKILL.md. pstack skills live in the adapted tree.
is_root_skill() {
  local name="$1"
  [ -f "$ROOT/$name/SKILL.md" ] && [ "$name" != "pstack" ] && [ "$name" != "pstack-claude-code" ]
}

is_pstack_skill() {
  [ -f "$ROOT/pstack-claude-code/skills/$1/SKILL.md" ]
}

skill_source() {
  local name="$1"
  if is_root_skill "$name"; then
    printf '%s\n' "$ROOT/$name"
  elif is_pstack_skill "$name"; then
    printf '%s\n' "$ROOT/pstack-claude-code/skills/$name"
  else
    return 1
  fi
}

list_root_skills() {
  local d name
  for d in "$ROOT"/*; do
    [ -d "$d" ] || continue
    name="$(basename "$d")"
    if is_root_skill "$name"; then
      printf '%s\n' "$name"
    fi
  done | sort
}

list_pstack_skills() {
  local d
  for d in "$ROOT/pstack-claude-code/skills"/*; do
    [ -f "$d/SKILL.md" ] || continue
    basename "$d"
  done | sort
}

SELECTED=()
if [ "$SKILLS_ARG" = "all" ]; then
  while IFS= read -r name; do
    SELECTED+=("$name")
  done < <(list_root_skills)
else
  IFS=',' read -r -a requested <<< "$SKILLS_ARG"
  for name in "${requested[@]}"; do
    name="$(echo "$name" | tr -d '[:space:]')"
    [ -n "$name" ] || continue
    if is_root_skill "$name"; then
      SELECTED+=("$name")
    elif is_pstack_skill "$name"; then
      WITH_PSTACK=1
      SELECTED+=("$name")
    else
      die "unknown skill: $name"
    fi
  done
fi

if [ "$WITH_PSTACK" -eq 1 ] && [ "$SKILLS_ARG" = "all" ]; then
  while IFS= read -r name; do
    SELECTED+=("$name")
  done < <(list_pstack_skills)
fi

[ "${#SELECTED[@]}" -gt 0 ] || die "no skills selected"

dest_dirs() {
  case "$TARGET" in
    claude) printf '%s\n' "$HOME/.claude/skills" ;;
    agents) printf '%s\n' "$HOME/.agents/skills" ;;
    gemini) printf '%s\n' "$HOME/.gemini/skills" ;;
    all)
      printf '%s\n' "$HOME/.claude/skills"
      printf '%s\n' "$HOME/.agents/skills"
      printf '%s\n' "$HOME/.gemini/skills"
      ;;
  esac
}

copy_skill() {
  local src="$1" dest_root="$2" name="$3"
  local dest="$dest_root/$name"
  if [ -e "$dest" ]; then
    if [ "$FORCE" -ne 1 ]; then
      echo "skip $name: $dest already exists (use --force to replace)"
      return 0
    fi
    echo "replace $dest"
    if [ "$DRY_RUN" -ne 1 ]; then
      rm -rf "$dest"
    fi
  fi
  echo "copy $src -> $dest"
  if [ "$DRY_RUN" -ne 1 ]; then
    mkdir -p "$dest_root"
    cp -a "$src" "$dest"
  fi
}

echo "miro-skills root: $ROOT"
echo "target: $TARGET"
echo "skills: ${SELECTED[*]}"
if [ "$DRY_RUN" -eq 1 ]; then
  echo "dry run: no files will be copied"
fi

if [ "$WITH_PSTACK" -eq 1 ]; then
  echo "note: pstack skills come from the adapted tree pstack-claude-code/."
  echo "note: those skills also read sibling skills plus pstack-claude-code/docs and agents/."
  echo "note: a flattened copy keeps sibling skills next to each other, but ../../docs paths resolve only inside the plugin tree."
  echo "note: some playbooks still mention Cursor-only tools: /deslop, control-cli, control-ui."
fi

while IFS= read -r dest_root; do
  echo "destination: $dest_root"
  for name in "${SELECTED[@]}"; do
    src="$(skill_source "$name")" || die "unknown skill: $name"
    copy_skill "$src" "$dest_root" "$name"
  done
done < <(dest_dirs)

echo "done"
