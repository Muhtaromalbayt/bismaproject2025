@echo off
echo ========================================
echo BISMA - Starting Local Servers
echo ========================================
echo.
echo Backend will run on: http://localhost:8787
echo Frontend will run on: http://localhost:5173
echo.
echo Press Ctrl+C in each window to stop the servers
echo.
pause

echo Starting Backend Server...
start "BISMA Backend" cmd /k "cd backend && npm run dev"

timeout /t 3 /nobreak >nul

echo Starting Frontend Server...
start "BISMA Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo Servers Started!
echo ========================================
echo.
echo Backend: http://localhost:8787
echo Frontend: http://localhost:5173
echo.
echo Open your browser and go to:
echo http://localhost:5173
echo.
echo Press any key to close this window...
pause >nul
