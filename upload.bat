@echo off
cd /d "%~dp0"
if not exist .git git init -b main
git config user.name >nul || git config user.name "Soeum Seang"
git config user.email >nul || git config user.email "soeumseang2005@gmail.com"
git add .
git commit -m "Deploy CV with GitHub Actions"
git remote get-url origin >nul 2>&1 || git remote add origin https://github.com/soeumseang2005-ux/cv_portfolio.git
git push -u origin main
pause
