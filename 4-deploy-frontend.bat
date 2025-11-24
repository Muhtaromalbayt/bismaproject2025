@echo off
echo ========================================
echo BISMA - Deploy Frontend
echo ========================================
echo.

echo [1/3] Installing frontend dependencies...
cd frontend
call npm install

echo.
echo [2/3] Building frontend for production...
echo.
call npm run build

echo.
echo [3/3] Deploying to Cloudflare Pages...
echo.
call npx wrangler pages deploy dist --project-name bisma-frontend

echo.
echo ========================================
echo Frontend Deployment Complete!
echo ========================================
echo.
echo Your website is now LIVE!
echo.
echo The URL will be shown above, something like:
echo https://bisma-frontend.pages.dev
echo.
pause

cd ..
echo.
echo ========================================
echo BISMA is now online! 🎉
echo ========================================
echo.
echo You can access your website at the URL shown above.
echo.
pause
