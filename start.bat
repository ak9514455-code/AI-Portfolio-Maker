@echo off
REM Portfolio Maker AI - Development Server Launcher
cls
echo.
echo ================================
echo   Portfolio Maker AI - Dev
echo ================================
echo.

REM Kill any existing node processes
taskkill /IM node.exe /F > nul 2>&1

echo [1/2] Starting Backend Server...
echo.
cd backend
start "Backend - Port 5001" cmd /k node index.js
cd ..

REM Wait a moment for backend to start
timeout /t 2 /nobreak

echo [2/2] Starting Frontend Server...
echo.
cd frontend
start "Frontend - Port 3000" cmd /k npm run dev
cd ..

echo.
echo ================================
echo   Servers Starting...
echo ================================
echo.
echo Backend:  http://localhost:5001
echo Frontend: http://localhost:3000
echo.
echo Press any key to exit this launcher...
pause > nul
