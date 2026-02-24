#!/usr/bin/env bash
set -euo pipefail
REPO_NAME="rails_semantic_kit"
GITHUB_USER="harsha-2024"

if [ ! -d .git ]; then
  git init
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "chore: scaffold rails_semantic_kit 0.1.0"
fi

git branch -M main
if command -v gh >/dev/null 2>&1; then
  gh repo create "$GITHUB_USER/$REPO_NAME" --source . --private --push || true
else
  echo "Create https://github.com/$GITHUB_USER/$REPO_NAME then run:"
  echo "  git remote add origin git@github.com:$GITHUB_USER/$REPO_NAME.git"
  echo "  git push -u origin main"
fi
