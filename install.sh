#!/bin/bash

# Microsoft Docs Shared Skills - Quick Setup
# This script helps teammates quickly install shared skills

echo "🔧 Setting up Microsoft Docs shared skills..."

# Create personal skills directory if it doesn't exist
mkdir -p ~/.copilot/skills

# Install skills
echo "📦 Installing migrate-public-pr skill..."
if [ -d "~/.copilot/skills/migrate-public-pr" ]; then
    echo "⚠️  migrate-public-pr already exists. Updating..."
    rm -rf ~/.copilot/skills/migrate-public-pr
fi

cp -r .github/skills/migrate-public-pr ~/.copilot/skills/

echo "✅ Setup complete!"
echo ""
echo "🎉 Available skills:"
echo "   - migrate-public-pr: Migrate PRs from public to private repos"
echo ""
echo "💡 Usage: Open VS Code Copilot and type '/migrate-public-pr' or describe your task"
echo "📖 Example: 'Pull over https://github.com/MicrosoftDocs/azure-docs/pull/123'"