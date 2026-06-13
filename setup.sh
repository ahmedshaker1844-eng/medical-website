#!/bin/bash

# Medical Center Management System - Quick Setup Script
# This script automates the setup of the medical center system

echo "🏥 Medical Center Management System - Setup"
echo "=========================================="

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Backend Setup
echo -e "${BLUE}Setting up Backend...${NC}"
cd backend || exit 1

if [ ! -f .env ]; then
    echo "Creating .env file..."
    cp .env.example .env 2>/dev/null || echo "Note: .env.example not found, please create .env manually"
fi

if [ ! -d node_modules ]; then
    echo "Installing dependencies..."
    npm install
fi

echo "Generating Prisma Client..."
npm run prisma:generate || true

echo "Setting up database..."
npm run db:push

echo "Seeding test data..."
npm run db:seed

cd ..

# Frontend Setup
echo -e "${BLUE}Setting up Frontend...${NC}"

if [ ! -f .env ]; then
    echo "Creating .env file..."
    cp .env.example .env 2>/dev/null || echo "Note: .env.example not found"
fi

if [ ! -d node_modules ]; then
    echo "Installing dependencies..."
    npm install
fi

echo -e "${GREEN}✅ Setup Complete!${NC}"
echo ""
echo -e "${YELLOW}📝 Next Steps:${NC}"
echo "1. Start Backend: cd backend && npm run dev"
echo "2. Start Frontend: npm run dev"
echo "3. Open http://localhost:5173/admin/login"
echo "4. Login with: admin@medical.com / Admin123!"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
