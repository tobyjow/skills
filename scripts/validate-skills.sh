#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
errors=0
validated=0

for skill_dir in "$ROOT_DIR"/*; do
  [ -d "$skill_dir" ] || continue
  dir_name="$(basename "$skill_dir")"
  case "$dir_name" in
    scripts|.*) continue ;;
  esac
  validated=$((validated + 1))
  skill_file="$skill_dir/SKILL.md"
  if [ ! -f "$skill_file" ]; then
    echo "ERROR: Missing SKILL.md in $skill_dir"
    errors=$((errors + 1))
    continue
  fi

  if ! awk 'NR==1 && $0=="---" {in_fm=1; next} in_fm && $0=="---" {found_end=1; exit} END {exit !found_end}' "$skill_file"; then
    echo "ERROR: Invalid or missing YAML frontmatter in $skill_file"
    errors=$((errors + 1))
  fi

  skill_name="$(awk '/^name:[[:space:]]*/ {sub(/^name:[[:space:]]*/, ""); gsub(/^["'\'']|["'\'']$/, ""); print; exit}' "$skill_file")"
  if [[ ! "$skill_name" =~ ^[a-z0-9-]+$ ]]; then
    echo "ERROR: Missing or invalid lowercase-hyphenated name in $skill_file"
    errors=$((errors + 1))
  elif [ "$skill_name" != "$dir_name" ]; then
    echo "ERROR: Frontmatter name '$skill_name' does not match directory '$dir_name' in $skill_file"
    errors=$((errors + 1))
  fi

  if ! grep -Eq '^description:' "$skill_file"; then
    echo "ERROR: Missing description in $skill_file"
    errors=$((errors + 1))
  fi

  while IFS= read -r raw_link; do
    target="${raw_link#](}"
    target="${target%)}"
    target="${target%%#*}"
    case "$target" in
      ""|http://*|https://*|mailto:*) continue ;;
    esac
    if [ ! -e "$skill_dir/$target" ]; then
      echo "ERROR: Broken relative link '$target' in $skill_file"
      errors=$((errors + 1))
    fi
  done < <(grep -oE '\]\([^)]+\)' "$skill_file" || true)

  echo "OK: $skill_file"
done

if [ "$validated" -eq 0 ]; then
  echo "ERROR: No skill directories found under $ROOT_DIR"
  exit 1
fi

if [ "$errors" -gt 0 ]; then
  echo "Validation failed with $errors error(s)."
  exit 1
fi

echo "All $validated skills validated successfully."
