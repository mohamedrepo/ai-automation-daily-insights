#!/bin/bash
# AI Insights Automation - Status Check Script
# This script validates the complete setup and provides status information

echo "🔍 AI Insights Automation - Status Check"
echo "========================================"

# Check if we're in the right directory
if [ ! -f "daily-ai-insights-workflow.json" ]; then
    echo "❌ Error: Not in the correct directory. Please run from the repository root."
    exit 1
fi

echo "📁 Repository Structure:"
echo "------------------------"

# Check core files
files=("daily-ai-insights-workflow.json" "daily-ai-insights-workflow-scheduled.json" "README.md" "AI-Insights-Workflow-README.md")
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ Missing: $file"
    fi
done

# Check sync scripts
echo ""
echo "🔄 Sync Scripts:"
echo "----------------"
scripts=("sync-to-github.ps1" "sync-to-github.bat" "sync-to-github.sh")
for script in "${scripts[@]}"; do
    if [ -f "$script" ]; then
        echo "✅ $script"
    else
        echo "❌ Missing: $script"
    fi
done

# Check GitHub Actions
echo ""
echo "⚡ GitHub Actions:"
echo "------------------"
if [ -f ".github/workflows/sync.yml" ]; then
    echo "✅ GitHub Actions workflow configured"
else
    echo "❌ Missing: .github/workflows/sync.yml"
fi

# Check git status
echo ""
echo "📊 Git Status:"
echo "--------------"
if git rev-parse --git-dir > /dev/null 2>&1; then
    echo "✅ Git repository initialized"

    # Check for remote
    if git remote get-url origin > /dev/null 2>&1; then
        echo "✅ GitHub remote configured"
        echo "   Remote URL: $(git remote get-url origin)"
    else
        echo "⚠️  No GitHub remote configured"
    fi

    # Check for uncommitted changes
    if [ -n "$(git status --porcelain)" ]; then
        echo "⚠️  Uncommitted changes detected"
        echo "   Run sync script to commit and push changes"
    else
        echo "✅ All changes committed"
    fi
else
    echo "❌ Not a git repository"
fi

# Validate JSON files
echo ""
echo "🔧 JSON Validation:"
echo "-------------------"
json_files=("daily-ai-insights-workflow.json" "daily-ai-insights-workflow-scheduled.json")
for file in "${json_files[@]}"; do
    if [ -f "$file" ]; then
        if jq empty "$file" 2>/dev/null; then
            echo "✅ $file - Valid JSON"
        else
            echo "❌ $file - Invalid JSON"
        fi
    fi
done

# Check for sensitive files
echo ""
echo "🔒 Security Check:"
echo "------------------"
sensitive_patterns=("*.key" "*.pem" ".env*" "n8n-credentials.json" "*password*" "*secret*")
found_sensitive=false
for pattern in "${sensitive_patterns[@]}"; do
    if compgen -G "$pattern" > /dev/null; then
        echo "❌ Found sensitive files matching: $pattern"
        found_sensitive=true
    fi
done
if [ "$found_sensitive" = false ]; then
    echo "✅ No sensitive files detected"
fi

echo ""
echo "🎯 Next Steps:"
echo "--------------"
echo "1. Create GitHub repository (if not done)"
echo "2. Set remote origin: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
echo "3. Run sync script: ./sync-to-github.sh (Linux/Mac) or .\sync-to-github.ps1 (Windows)"
echo "4. Import workflow in n8n and configure credentials"
echo "5. Test manual workflow, then activate scheduled version"

echo ""
echo "✨ Setup complete! Your AI insights automation is ready."