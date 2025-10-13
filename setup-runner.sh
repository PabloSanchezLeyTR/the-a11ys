#!/bin/bash

# GitHub Actions Runner Setup Script
# This script configures a self-hosted runner for the repository

echo "🚀 Setting up GitHub Actions Self-Hosted Runner"
echo "=============================================="

# Check if we're in the right directory
if [ ! -d "actions-runner" ]; then
    echo "❌ Error: actions-runner directory not found!"
    echo "Please run this script from the repository root directory."
    exit 1
fi

cd actions-runner

# Check if runner is already configured
if [ -f ".runner" ]; then
    echo "⚠️  Runner already configured. To reconfigure, remove .runner file first."
    echo "Current runner status:"
    cat .runner 2>/dev/null || echo "Cannot read runner status"
    exit 0
fi

echo ""
echo "📋 To configure the runner, you'll need:"
echo "1. Go to: https://github.com/PabloSanchezLeyTR/the-a11ys/settings/actions/runners/new"
echo "2. Copy the token from the GitHub page"
echo "3. Run the configuration command below with your token:"
echo ""
echo "Configuration command:"
echo "./config.sh --url https://github.com/PabloSanchezLeyTR/the-a11ys --token YOUR_TOKEN_HERE --name 'local-runner' --work _work --labels self-hosted,macOS,local"
echo ""
echo "After configuration, start the runner with:"
echo "./run.sh"
echo ""
echo "🔒 Security Notes:"
echo "- The runner files are already added to .gitignore"
echo "- Never commit .runner or .credentials files"
echo "- This runner will only work on your local machine"
echo ""
echo "🛑 To stop the runner, press Ctrl+C in the terminal where it's running"
echo "🗑️  To unregister the runner, run: ./config.sh remove --token YOUR_TOKEN"

cd ..