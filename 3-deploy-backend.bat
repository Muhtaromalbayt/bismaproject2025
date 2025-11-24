@echo off
echo ========================================
echo BISMA - Deploy Backend
echo ========================================
echo.

echo [1/3] Installing backend dependencies...
cd backend
call npm install

echo.
echo [2/3] Building backend...
echo.

echo.
echo [3/3] Deploying to Cloudflare Workers...
echo.
call npm run deploy

echo.
echo ========================================
echo IMPORTANT: Copy the Worker URL above!
echo ========================================
echo.
echo The URL looks like:
echo https://bisma-backend.YOUR-NAME.workers.dev
echo.
echo You will need this URL for the frontend deployment.
echo.
pause

cd ..
echo.
echo ========================================
echo Backend Deployment Complete!
echo ========================================
echo.
echo Next step: Run deploy-frontend.bat
echo.
pause
