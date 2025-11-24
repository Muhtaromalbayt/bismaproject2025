@echo off
echo ========================================
echo BISMA - Cloudflare Setup
echo ========================================
echo.

echo [1/3] Login to Cloudflare...
echo This will open your browser. Please login with your Cloudflare account.
echo.
pause
call wrangler login

echo.
echo [2/3] Creating D1 Database...
echo.
call wrangler d1 create bisma-db

echo.
echo ========================================
echo IMPORTANT: Copy the database_id above!
echo ========================================
echo.
echo Please:
echo 1. Copy the 'database_id' from the output above
echo 2. Open: backend\wrangler.toml
echo 3. Replace the database_id with your copied ID
echo 4. Save the file
echo.
echo Example:
echo database_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
echo.
pause

echo.
echo [3/3] Initializing database schema...
echo.
call wrangler d1 execute bisma-db --remote --file=db/schema.sql

echo.
echo ========================================
echo Cloudflare Setup Complete!
echo ========================================
echo.
echo Next step: Run deploy-backend.bat
echo.
pause
