@echo off
echo ========================================
echo BISMA - Setup Wrangler CLI
echo ========================================
echo.

echo [1/2] Installing Wrangler globally...
call npm install -g wrangler

echo.
echo [2/2] Verifying installation...
call wrangler --version

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Run: setup-cloudflare.bat
echo 2. Follow the instructions
echo.
pause
