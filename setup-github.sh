#!/bin/bash

# GitHub Setup Helper Script for Cricket Game
# Replace YOUR_USERNAME and YOUR_REPOSITORY_NAME with your actual values

echo "🏏 Cricket Game GitHub Setup Helper"
echo "=================================="
echo ""
echo "Before running this script:"
echo "1. Go to https://github.com"
echo "2. Create a new repository (public)"
echo "3. DO NOT initialize with README, .gitignore, or license"
echo "4. Copy your repository URL"
echo ""
echo "Then edit this script and replace YOUR_USERNAME and YOUR_REPOSITORY_NAME"
echo ""

# TODO: Replace these with your actual GitHub details
GITHUB_USERNAME="YOUR_USERNAME"
REPOSITORY_NAME="YOUR_REPOSITORY_NAME"

echo "Current setup will connect to:"
echo "https://github.com/$GITHUB_USERNAME/$REPOSITORY_NAME"
echo ""
read -p "Is this correct? (y/n): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Connecting to GitHub..."
    
    # Add remote origin
    git remote add origin "https://github.com/$GITHUB_USERNAME/$REPOSITORY_NAME.git"
    
    # Push to GitHub
    git push -u origin main
    
    echo ""
    echo "✅ Success! Your cricket game is now on GitHub!"
    echo ""
    echo "🌐 To enable GitHub Pages:"
    echo "1. Go to your repository on GitHub"
    echo "2. Click 'Settings' tab"
    echo "3. Scroll down to 'Pages' section"
    echo "4. Under 'Source', select 'Deploy from a branch'"
    echo "5. Choose 'main' branch and '/ (root)' folder"
    echo "6. Click 'Save'"
    echo ""
    echo "🎮 Your game will be available at:"
    echo "https://$GITHUB_USERNAME.github.io/$REPOSITORY_NAME"
    echo ""
else
    echo "❌ Please edit this script with your correct GitHub details first."
fi