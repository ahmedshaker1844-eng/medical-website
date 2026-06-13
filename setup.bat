@echo off
REM Medical Center Management System - Quick Setup Script (Windows)
REM This script automates the setup of the medical center system

echo.
echo ========================================
echo  Medical Center Management System Setup
echo ========================================
echo.

REM Backend Setup
echo [1/4] Setting up Backend...
cd backend

if not exist .env (
    echo Creating .env file...
    copy .env.example .env >nul 2>&1
)

if not exist node_modules (
    echo Installing backend dependencies...
    call npm install
)

echo Generating Prisma Client...
call npm run prisma:generate

echo Setting up database...
call npm run db:push

echo Seeding test data...
call npm run db:seed

cd ..

REM Frontend Setup
echo.
echo [2/4] Setting up Frontend...

if not exist .env (
    echo Creating .env file...
    copy .env.example .env >nul 2>&1
)

if not exist node_modules (
    echo Installing frontend dependencies...
    call npm install
)

echo.
echo ========================================
echo [3/4] Setup Complete!
echo ========================================
echo.
echo Next Steps:
echo 1. Start Backend: cd backend ^&^& npm run dev
echo 2. Start Frontend: npm run dev
echo 3. Open http://localhost:5173/admin/login
echo 4. Login with: admin@medical.com / Admin123!
echo.
echo Happy coding! 
echo.
pause
