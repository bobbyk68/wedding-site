#!/bin/bash

# 1. Initialize Git if not already done
if [ ! -d ".git" ]; then
    echo "Initializing local repository..."
    git init
    git branch -M main
fi

# 2. Check for Remote Origin
REMOTE=$(git remote get-url origin 2>/dev/null)

if [ -z "$REMOTE" ]; then
    echo "----------------------------------------------------"
    echo "No remote repository detected."
    echo "Please create an empty repo on GitHub and paste the URL here."
    echo "Example: https://github.com/yourname/wedding-site.git"
    echo "----------------------------------------------------"
    read -p "Repo URL: " REPO_URL
    
    if [ -z "$REPO_URL" ]; then
        echo "Error: URL cannot be empty."
        exit 1
    fi

    git remote add origin "$REPO_URL"
else
    echo "Pushing to: $REMOTE"
fi

# 3. Add, Commit, Push
echo "Staging files..."
git add .

# Prompt for commit message, default to timestamp if empty
read -p "Enter commit message (Press Enter for default): " MSG
if [ -z "$MSG" ]; then
    MSG="Site update: $(date +'%Y-%m-%d %H:%M:%S')"
fi

echo "Committing..."
git commit -m "$MSG"

echo "Pushing to GitHub..."
git push -u origin main

echo "Done! Your site should be live in 1-2 minutes."
