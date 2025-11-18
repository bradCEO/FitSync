# GitHub Setup - Manual Commands

## Step 1: Install Xcode Command Line Tools (if needed)
If you see xcode-select errors, run:
```bash
xcode-select --install
```
Then follow the installation prompts.

## Step 2: Configure Git (if not already done)
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Step 3: Initialize Git Repository
```bash
cd /Users/bradhoang/FitSync
git init
```

## Step 4: Add All Files
```bash
git add .
```

## Step 5: Create Initial Commit
```bash
git commit -m "Initial commit: FitSync mobile fitness app with dynamic nutrition planner"
```

## Step 6: Create GitHub Repository
1. Go to https://github.com/new
2. Repository name: `FitSync` (or any name you prefer)
3. Choose Public or Private
4. **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click "Create repository"

## Step 7: Add Remote and Push
Replace `YOUR_USERNAME` with your GitHub username:

```bash
git remote add origin https://github.com/YOUR_USERNAME/FitSync.git
git branch -M main
git push -u origin main
```

If you're using SSH instead of HTTPS:
```bash
git remote add origin git@github.com:YOUR_USERNAME/FitSync.git
git branch -M main
git push -u origin main
```

## Authentication
- **HTTPS**: You'll need a Personal Access Token (create at https://github.com/settings/tokens)
- **SSH**: Make sure you have SSH keys set up with GitHub

## Troubleshooting
If you get authentication errors:
- For HTTPS: Use a Personal Access Token instead of password
- For SSH: Ensure your SSH key is added to GitHub
- Try: `git push -u origin main --force` (only if you're sure, this overwrites remote)
