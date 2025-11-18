#!/bin/bash

# FitSync - GitHub Setup Script
# Run this script to initialize git and prepare for GitHub push

echo "🚀 Setting up FitSync for GitHub..."

# Check if git is configured
if [ -z "$(git config user.name)" ]; then
    echo "⚠️  Git is not configured. Please run:"
    echo "   git config --global user.name 'Your Name'"
    echo "   git config --global user.email 'your.email@example.com'"
    echo ""
    read -p "Do you want to configure git now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        read -p "Enter your name: " name
        read -p "Enter your email: " email
        git config --global user.name "$name"
        git config --global user.email "$email"
        echo "✅ Git configured!"
    else
        echo "Please configure git manually and run this script again."
        exit 1
    fi
fi

# Initialize git repository
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
    echo "✅ Repository initialized!"
else
    echo "✅ Git repository already exists"
fi

# Add all files
echo "📝 Adding files to git..."
git add .

# Create initial commit
echo "💾 Creating initial commit..."
git commit -m "Initial commit: FitSync mobile fitness app with dynamic nutrition planner"

echo ""
echo "✅ Local git repository is ready!"
echo ""
echo "📋 Next steps to push to GitHub:"
echo ""
echo "1. Create a new repository on GitHub (https://github.com/new)"
echo "2. Copy the repository URL (e.g., https://github.com/username/FitSync.git)"
echo "3. Run these commands:"
echo ""
echo "   git remote add origin <YOUR_REPO_URL>"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "Or if you already have a GitHub repo URL, run:"
echo "   ./push-to-github.sh <YOUR_REPO_URL>"
