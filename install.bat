@echo off
REM Microsoft Docs Shared Skills - Quick Setup (Windows)
REM This script helps teammates quickly install shared skills

echo 🔧 Setting up Microsoft Docs shared skills...

REM Create personal skills directory if it doesn't exist
if not exist "%USERPROFILE%\.copilot\skills" mkdir "%USERPROFILE%\.copilot\skills"

REM Install skills  
echo 📦 Installing migrate-public-pr skill...
if exist "%USERPROFILE%\.copilot\skills\migrate-public-pr" (
    echo ⚠️  migrate-public-pr already exists. Updating...
    rmdir /s /q "%USERPROFILE%\.copilot\skills\migrate-public-pr"
)

xcopy /e /i ".github\skills\migrate-public-pr" "%USERPROFILE%\.copilot\skills\migrate-public-pr"

echo ✅ Setup complete!
echo.
echo 🎉 Available skills:
echo    - migrate-public-pr: Migrate PRs from public to private repos
echo.
echo 💡 Usage: Open VS Code Copilot and type '/migrate-public-pr' or describe your task
echo 📖 Example: 'Pull over https://github.com/MicrosoftDocs/azure-docs/pull/123'
pause