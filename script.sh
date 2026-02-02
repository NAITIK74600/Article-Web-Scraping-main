#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./script.sh <github_repo_url>
# Example:
#   ./script.sh https://github.com/NAITIK74600/Article-Web-Scraping-main.git

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <github_repo_url>" >&2
  exit 1
fi

REPO_URL="$1"

# Initialize git if needed
if [ ! -d .git ]; then
  git init
fi

# Ensure main branch
if git show-ref --quiet refs/heads/main; then
  git checkout main
else
  git checkout -b main
fi

# Add files and commit
if ! git diff --quiet || ! git diff --cached --quiet || [ -z "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "Initial commit" || true
fi

# Set remote
if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

# Push to origin/main
git push -u origin main
