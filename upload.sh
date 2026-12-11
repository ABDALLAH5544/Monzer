#!/data/data/com.termux/files/usr/bin/bash
set -e

GITHUB_USER="ABDALLAH5544"
GITHUB_EMAIL="aqra376@gmail.com"
REPO_NAME="Monzer"
REPO_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo "=== MONZER UPLOADER ==="

pkg install git -y

git config --global user.name "$GITHUB_USER"
git config --global user.email "$GITHUB_EMAIL"
git config --global --add safe.directory "$PWD"

git init
git branch -M main
git add .

git commit -m "Upload Monzer Project" || true

git remote set-url origin "$REPO_URL" 2>/dev/null || \
git remote add origin "$REPO_URL"

git push -u origin main

echo "=== UPLOAD SUCCESSFUL ==="
echo "https://github.com/$GITHUB_USER/$REPO_NAME"
