#!/usr/bin/env bash
# GitHub に初回公開する場合: 先に `gh auth login` を実行してください。
set -euo pipefail
cd "$(dirname "$0")"
REPO_NAME="${1:-my-portfolio}"
exec gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
