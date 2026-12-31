#!/usr/bin/env bash
# Cursor Cloud install: optional gh auth from BROAD_REPO_TOKEN.
set -euo pipefail

export GH_TOKEN="${BROAD_REPO_TOKEN:-${GH_TOKEN:-}}"
export GITHUB_TOKEN="${GITHUB_TOKEN:-${GH_TOKEN:-}}"

if [[ "${CLOUD_INSTALL_SKIP_SYSTEM_DEPS:-}" == "1" ]]; then
  echo "upvoted install ok (CLOUD_INSTALL_SKIP_SYSTEM_DEPS=1)"
  exit 0
fi

if [[ -n "${BROAD_REPO_TOKEN:-}" ]]; then
  echo "${BROAD_REPO_TOKEN}" | gh auth login --hostname github.com --with-token 2>/dev/null || true
  gh auth setup-git 2>/dev/null || true
fi

echo "upvoted install ok"