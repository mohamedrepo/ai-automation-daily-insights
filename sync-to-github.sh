#!/bin/bash

# Manual sync script for GitHub repository
echo "🔄 Syncing with GitHub..."

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "❌ Not a git repository!"
    exit 1
fi

# Check for uncommitted changes
if git diff --quiet && git diff --staged --quiet; then
    echo "📋 No changes to commit."
else
    echo "📝 Committing changes..."
    git add .
    git commit -m "Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
fi

# Check if we have a remote origin
if git remote get-url origin > /dev/null 2>&1; then
    echo "⬆️  Pushing to GitHub..."
    if git push origin main; then
        echo "✅ Successfully synced with GitHub!"
        echo "🌐 Repository URL: $(git remote get-url origin)"
    else
        echo "❌ Failed to push to GitHub."
        exit 1
    fi
else
    echo "⚠️  No remote origin configured."
    echo "   Run: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
    exit 1
fi