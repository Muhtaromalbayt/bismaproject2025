@echo off
echo ========================================
echo BISMA - Local Development Setup
echo ========================================
echo.

echo [1/4] Installing Backend Dependencies...
cd backend
call npm install
cd ..

echo.
echo [2/4] Installing Frontend Dependencies...
cd frontend
call npm install
cd ..

echo.
echo [3/4] Creating Local Database...
cd backend
call npx wrangler d1 execute bisma-db --local --file=../db/schema.sql
cd ..

echo.
echo [4/4] Setup Complete!
echo.
echo ========================================
echo Local Development Ready!
echo ========================================
echo.
echo Next step: Run start-local.bat to start the servers
echo.
pause
