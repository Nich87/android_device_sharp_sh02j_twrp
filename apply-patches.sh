#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

DEVICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$DEVICE_DIR/../../.." && pwd)"
PATCH_DIR="$DEVICE_DIR/patches"

MODE="apply"
case "${1:-}" in
  "") ;;
  --check) MODE="check" ;;
  --revert) MODE="revert" ;;
  *)
    echo "Usage: $0 [--check|--revert]" >&2
    exit 2
    ;;
esac

ENTRIES=(
  "bootable/recovery|bootable-recovery.patch"
  "build/make|build-make.patch"
)

# Preflight all targets before modifying any worktree.
ACTIONS=()
for entry in "${ENTRIES[@]}"; do
  repo_rel="${entry%%|*}"
  patch_name="${entry#*|}"
  repo_dir="$ROOT_DIR/$repo_rel"
  patch_file="$PATCH_DIR/$patch_name"

  if [ ! -d "$repo_dir" ]; then
    echo "Missing project directory: $repo_dir" >&2
    exit 1
  fi
  if [ ! -f "$patch_file" ]; then
    echo "Missing patch file: $patch_file" >&2
    exit 1
  fi

  if [ "$MODE" = "revert" ]; then
    if git -C "$repo_dir" apply --reverse --check "$patch_file" 2>/dev/null; then
      ACTIONS+=("revert|$repo_rel|$patch_file")
    elif git -C "$repo_dir" apply --check "$patch_file" 2>/dev/null; then
      ACTIONS+=("skip|$repo_rel|$patch_file")
    else
      echo "Conflict reverting $patch_name in $repo_rel" >&2
      exit 1
    fi
  else
    if git -C "$repo_dir" apply --check "$patch_file" 2>/dev/null; then
      ACTIONS+=("apply|$repo_rel|$patch_file")
    elif git -C "$repo_dir" apply --reverse --check "$patch_file" 2>/dev/null; then
      ACTIONS+=("skip|$repo_rel|$patch_file")
    else
      echo "Conflict applying $patch_name in $repo_rel" >&2
      exit 1
    fi
  fi
done

for action in "${ACTIONS[@]}"; do
  op="${action%%|*}"
  rest="${action#*|}"
  repo_rel="${rest%%|*}"
  patch_file="${rest#*|}"
  repo_dir="$ROOT_DIR/$repo_rel"

  if [ "$MODE" = "check" ]; then
    echo "[$op] $repo_rel ($(basename "$patch_file"))"
    continue
  fi

  case "$op" in
    apply)
      git -C "$repo_dir" apply "$patch_file"
      echo "[applied] $repo_rel ($(basename "$patch_file"))"
      ;;
    revert)
      git -C "$repo_dir" apply --reverse "$patch_file"
      echo "[reverted] $repo_rel ($(basename "$patch_file"))"
      ;;
    skip)
      echo "[skip] $repo_rel ($(basename "$patch_file"))"
      ;;
  esac
done
