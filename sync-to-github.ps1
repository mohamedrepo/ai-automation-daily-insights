# Manual sync script for GitHub repository
Write-Host "🔄 Syncing with GitHub..." -ForegroundColor Yellow

try {
    # Check if we're in a git repository
    git rev-parse --git-dir > $null 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Not a git repository!" -ForegroundColor Red
        exit 1
    }

    # Check for uncommitted changes
    $hasChanges = $false
    git diff --quiet
    if ($LASTEXITCODE -ne 0) { $hasChanges = $true }
    git diff --staged --quiet
    if ($LASTEXITCODE -ne 0) { $hasChanges = $true }

    if ($hasChanges) {
        Write-Host "📝 Committing changes..." -ForegroundColor Cyan
        git add .
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        git commit -m "Auto-sync: $timestamp"
    } else {
        Write-Host "📋 No changes to commit." -ForegroundColor Gray
    }

    # Check if we have a remote origin
    git remote get-url origin > $null 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "⬆️  Pushing to GitHub..." -ForegroundColor Yellow
        git push origin main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Successfully synced with GitHub!" -ForegroundColor Green
            $remoteUrl = git remote get-url origin
            Write-Host "🌐 Repository URL: $remoteUrl" -ForegroundColor Blue
        } else {
            Write-Host "❌ Failed to push to GitHub." -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host "⚠️  No remote origin configured." -ForegroundColor Yellow
        Write-Host "   Run: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git" -ForegroundColor Cyan
        exit 1
    }
} catch {
    Write-Host "❌ Error during sync: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}