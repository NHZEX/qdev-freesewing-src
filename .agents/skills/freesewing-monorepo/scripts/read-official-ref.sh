#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  read-official-ref.sh <repo-path> <head|stable|latest-release|develop> [relative-path]

Read a tracked file from an official FreeSewing ref instead of the working tree.

Examples:
  read-official-ref.sh /repo stable packages/core/src/design.mjs
  printf '%s\n' designs/crux/src/index.mjs | read-official-ref.sh /repo develop
EOF
}

main() {
  if [[ $# -lt 2 || $# -gt 3 ]]; then
    usage >&2
    exit 1
  fi

  local repo_path=$1
  local mode=$2
  local relative_path=
  local resolved_ref=

  if [[ ! -d "$repo_path/.git" ]]; then
    echo "Not a git repository: $repo_path" >&2
    exit 1
  fi

  case "$mode" in
    head)
      resolved_ref="HEAD"
      ;;
    stable)
      resolved_ref="v4.6.0"
      ;;
    latest-release)
      resolved_ref=$(
        git -C "$repo_path" tag --sort=-v:refname |
          grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' |
          head -n 1
      )
      if [[ -z "$resolved_ref" ]]; then
        echo "No stable semver tag found in $repo_path" >&2
        exit 1
      fi
      ;;
    develop)
      resolved_ref="origin/develop"
      ;;
    *)
      echo "Unknown mode: $mode" >&2
      usage >&2
      exit 1
      ;;
  esac

  if [[ $# -eq 3 ]]; then
    relative_path=$3
  elif [[ ! -t 0 ]]; then
    IFS= read -r relative_path
  fi

  if [[ -z "${relative_path:-}" ]]; then
    echo "Missing relative path. Pass it as the third argument or on stdin." >&2
    usage >&2
    exit 1
  fi

  if [[ "$relative_path" = /* ]]; then
    echo "Use a repository-relative path, not an absolute path: $relative_path" >&2
    exit 1
  fi

  git -C "$repo_path" show "${resolved_ref}:${relative_path}"
}

main "$@"
