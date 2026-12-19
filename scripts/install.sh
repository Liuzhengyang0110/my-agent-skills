#!/usr/bin/env bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd -P)
home_dir=$HOME
dry=0
remove=0
while (($#)); do
  case "$1" in
    --home) home_dir=${2:?Missing home}; shift 2 ;;
    --dry-run) dry=1; shift ;;
    --uninstall) remove=1; shift ;;
    --*) echo "Unknown option: $1" >&2; exit 2 ;;
    *) break ;;
  esac
done
if (($# == 0)); then
  for src in "$repo"/skills/*; do set -- "$@" "${src##*/}"; done
fi
for n in "$@"; do
  [[ "$n" =~ ^[a-z0-9][a-z0-9-]*$ && -f "$repo/skills/$n/SKILL.md" && ! -L "$repo/skills/$n" ]] || { echo "Invalid skill: $n" >&2; exit 2; }
done
conflicts=0
for n in "$@"; do
  src="$repo/skills/$n"
  parent="$home_dir/.codex/skills"
  if [[ $n == code-simplification ]]; then parent="$home_dir/.agents/skills"; fi
  dest="$parent/$n"
  if [[ -L "$dest" && $(readlink "$dest") == "$src" ]]; then
    if ((remove)); then
      echo "Unlink $dest"
      if ((!dry)); then unlink "$dest"; fi
    else echo "OK $dest"; fi
  elif [[ -e "$dest" || -L "$dest" ]]; then
    echo "Conflict, unchanged: $dest" >&2
    conflicts=1
  elif ((!remove)); then
    echo "Link $dest -> $src"
    if ((!dry)); then mkdir -p "$parent"; ln -s "$src" "$dest"; fi
  fi
done
exit "$conflicts"

