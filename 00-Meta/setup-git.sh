#!/bin/bash
# Run this script once from your Mac terminal to finish Git setup
# Usage: cd ~/Projects/personal-brain/Brain && bash 00-Meta/setup-git.sh

set -e

VAULT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
echo "📁 Vault: $VAULT_DIR"
cd "$VAULT_DIR"

# Init (idempotent)
git init
git branch -M main
git config user.name "Minh Le"
git config user.email "libraminh@gmail.com"

# SSH config: use id_rsa_minhle
git config core.sshCommand "ssh -i ~/.ssh/id_rsa_minhle -o IdentitiesOnly=yes"

# Remote
git remote remove origin 2>/dev/null || true
git remote add origin git@github.com:libraminh/brain.git
echo "✅ Remote: $(git remote -v | head -1)"

# Commit
git add -A
git status --short

git commit -m "feat: initial vault setup

- PARA + Zettelkasten folder structure (32 dirs)
- 00-Meta/Conventions.md — rulebook for AI & humans
- 99-Templates: _daily, _concept, _pattern, _project, _person, _commit-summary, _book, _insight
- 00-Meta/MOCs: Home, Work, Knowledge, Personal
- .gitignore for Obsidian vault"

echo ""
echo "✅ Committed. Pushing to GitHub..."
git push -u origin main

echo ""
echo "🎉 Done! Vault is live at https://github.com/libraminh/brain"

# Clean up this script after success
echo "Removing setup script..."
rm -- "$0"
