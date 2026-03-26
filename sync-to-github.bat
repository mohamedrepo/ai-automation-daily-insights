@echo off
echo 🔄 Syncing with GitHub...

REM Check if we're in a git repository
git rev-parse --git-dir >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Not a git repository!
    exit /b 1
)

REM Check for uncommitted changes
git diff --quiet >nul 2>&1
set has_changes=%errorlevel%
git diff --staged --quiet >nul 2>&1
if %errorlevel% neq 0 set has_changes=1

if %has_changes% neq 0 (
    echo 📝 Committing changes...
    git add .
    for /f "tokens=2 delims==" %%i in ('wmic os get localdatetime /value') do set datetime=%%i
    set timestamp=%datetime:~0,4%-%datetime:~4,2%-%datetime:~6,2% %datetime:~8,2%:%datetime:~10,2%:%datetime:~12,2%
    git commit -m "Auto-sync: %timestamp%"
) else (
    echo 📋 No changes to commit.
)

REM Check if we have a remote origin
git remote get-url origin >nul 2>&1
if %errorlevel% equ 0 (
    echo ⬆️  Pushing to GitHub...
    git push origin main
    if %errorlevel% equ 0 (
        echo ✅ Successfully synced with GitHub!
        for /f "tokens=*" %%i in ('git remote get-url origin') do echo 🌐 Repository URL: %%i
    ) else (
        echo ❌ Failed to push to GitHub.
        exit /b 1
    )
) else (
    echo ⚠️  No remote origin configured.
    echo    Run: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
    exit /b 1
)