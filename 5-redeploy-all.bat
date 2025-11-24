@echo off
echo ========================================
echo BISMA - Quick Redeploy
echo ========================================
echo.
echo This script will redeploy both backend and frontend
echo Use this when you make changes to your code.
echo.
pause

echo.
echo [1/4] Deploying Backend...
cd backend
call npm run deploy
cd ..

echo.
echo [2/4] Building Frontend...
cd frontend
call npm run build

echo.
echo [3/4] Deploying Frontend...
call npx wrangler pages deploy dist --project-name bisma-frontend
cd ..

echo.
echo ========================================
echo Redeploy Complete! 🎉
echo ========================================
echo.
echo Your changes are now live!
echo.
pause
