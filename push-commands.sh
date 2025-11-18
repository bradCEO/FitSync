#!/bin/bash

# FitSync - Manual GitHub Push Commands
# Copy and paste these commands into your terminal

echo "📦 Step 1: Initializing git repository..."
git init

echo "📝 Step 2: Adding all files..."
git add .

echo "💾 Step 3: Creating initial commit..."
git commit -m "Initial commit: FitSync mobile fitness app with dynamic nutrition planner"

echo ""
echo "✅ Local repository is ready!"
echo ""
echo "📋 Next steps:"
echo "1. Create a repository on GitHub: https://github.com/new"
echo "2. Name it 'FitSync' (or your preferred name)"
echo "3. DO NOT initialize with README/gitignore/license"
echo "4. Copy the repository URL"
echo "5. Run these commands (replace YOUR_USERNAME and REPO_NAME):"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "Or if using SSH:"
echo "   git remote add origin git@github.com:YOUR_USERNAME/REPO_NAME.git"
echo "   git branch -M main"
echo "   git push -u origin main"
