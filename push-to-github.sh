#!/bin/bash

# FitSync - Push to GitHub Script
# Usage: ./push-to-github.sh <github-repo-url>

if [ -z "$1" ]; then
    echo "❌ Error: Please provide your GitHub repository URL"
    echo "Usage: ./push-to-github.sh <github-repo-url>"
    echo "Example: ./push-to-github.sh https://github.com/username/FitSync.git"
    exit 1
fi

REPO_URL=$1

echo "🚀 Pushing FitSync to GitHub..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit: FitSync mobile fitness app with dynamic nutrition planner"
fi

# Check if remote already exists
if git remote get-url origin >/dev/null 2>&1; then
    echo "🔄 Updating remote URL..."
    git remote set-url origin "$REPO_URL"
else
    echo "➕ Adding remote repository..."
    git remote add origin "$REPO_URL"
fi

# Set main branch
echo "🌿 Setting main branch..."
git branch -M main

# Push to GitHub
echo "📤 Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo "🔗 View your repo at: $REPO_URL"
else
    echo ""
    echo "❌ Push failed. Please check:"
    echo "   1. Your GitHub repository exists"
    echo "   2. You have push access"
    echo "   3. You're authenticated (use GitHub CLI or SSH keys)"
    echo ""
    echo "💡 Tip: If using HTTPS, you may need a Personal Access Token"
    echo "   Or use GitHub CLI: gh auth login"
fi
