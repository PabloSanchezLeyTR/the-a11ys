#!/bin/bash

# Script to toggle between self-hosted and GitHub-hosted runners

WORKFLOW_FILE=".github/workflows/PullRequest.yml"

if [ ! -f "$WORKFLOW_FILE" ]; then
    echo "❌ Error: Workflow file not found at $WORKFLOW_FILE"
    exit 1
fi

# Check current runner type
CURRENT_RUNNER=$(grep "runs-on:" "$WORKFLOW_FILE" | head -1 | awk '{print $2}' | tr -d '#')

echo "🔄 GitHub Actions Runner Toggle"
echo "==============================="
echo "Current runner: $CURRENT_RUNNER"
echo ""

if [[ "$1" == "local" ]]; then
    echo "🏠 Switching to self-hosted runner..."
    if command -v sed >/dev/null 2>&1; then
        sed -i '' 's/runs-on: ubuntu-latest.*/runs-on: self-hosted/' "$WORKFLOW_FILE"
    else
        echo "❌ Error: sed command not available"
        exit 1
    fi
    echo "✅ Switched to self-hosted runner"
    echo "⚠️  Make sure to configure and start your local runner first!"
    echo "   Run: ./setup-runner.sh for instructions"
    
elif [[ "$1" == "github" ]]; then
    echo "☁️  Switching to GitHub-hosted runner..."
    if command -v sed >/dev/null 2>&1; then
        sed -i '' 's/runs-on: self-hosted.*/runs-on: ubuntu-latest # Changed from self-hosted for testing/' "$WORKFLOW_FILE"
    else
        echo "❌ Error: sed command not available"
        exit 1
    fi
    echo "✅ Switched to GitHub-hosted runner (ubuntu-latest)"
    
else
    echo "Usage: $0 {local|github}"
    echo ""
    echo "Commands:"
    echo "  local   - Switch to self-hosted runner"
    echo "  github  - Switch to GitHub-hosted runner (ubuntu-latest)"
    echo ""
    echo "Current configuration in $WORKFLOW_FILE:"
    grep -n "runs-on:" "$WORKFLOW_FILE" | head -1
    exit 1
fi

echo ""
echo "Updated configuration:"
grep -n "runs-on:" "$WORKFLOW_FILE" | head -1