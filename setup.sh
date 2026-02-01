#!/bin/bash
# Quick Setup Script for BCFS Local Development

set -e

echo "🚀 BCFS Local Development Setup"
echo "================================"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo -e "${BLUE}Checking prerequisites...${NC}"

if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 16+."
    exit 1
fi

if ! command -v npm &> /dev/null; then
    echo "❌ npm not found. Please install npm."
    exit 1
fi

echo -e "${GREEN}✓ Node.js $(node --version)${NC}"
echo -e "${GREEN}✓ npm $(npm --version)${NC}"

# Create .env from example
echo -e "${BLUE}\nSetting up environment...${NC}"
if [ ! -f ".env" ]; then
    cp .env.example .env
    echo -e "${GREEN}✓ Created .env file${NC}"
else
    echo -e "${YELLOW}⚠ .env already exists${NC}"
fi

# Install root dependencies
echo -e "${BLUE}\nInstalling root dependencies...${NC}"
npm install > /dev/null 2>&1
echo -e "${GREEN}✓ Root dependencies installed${NC}"

# Install contracts dependencies
echo -e "${BLUE}\nSetting up smart contracts...${NC}"
cd contracts
npm install > /dev/null 2>&1
npm run compile > /dev/null 2>&1
echo -e "${GREEN}✓ Smart contracts compiled${NC}"
cd ..

# Install backend dependencies
echo -e "${BLUE}\nSetting up backend...${NC}"
cd backend
npm install > /dev/null 2>&1
echo -e "${GREEN}✓ Backend dependencies installed${NC}"
cd ..

# Install frontend dependencies
echo -e "${BLUE}\nSetting up frontend...${NC}"
cd frontend
npm install > /dev/null 2>&1
echo -e "${GREEN}✓ Frontend dependencies installed${NC}"
cd ..

# Print next steps
echo -e "\n${GREEN}================================${NC}"
echo -e "${GREEN}✓ Setup Complete!${NC}"
echo -e "${GREEN}================================${NC}"

echo -e "\n${BLUE}Next Steps:${NC}"
echo -e "\n1. ${YELLOW}Start Hardhat Network (Terminal 1):${NC}"
echo -e "   cd contracts && npx hardhat node"

echo -e "\n2. ${YELLOW}Deploy Smart Contract (Terminal 2):${NC}"
echo -e "   cd contracts && npm run contracts:deploy:localhost"
echo -e "   (Copy the contract address and update .env)"

echo -e "\n3. ${YELLOW}Start Backend (Terminal 3):${NC}"
echo -e "   cd backend && npm run dev"

echo -e "\n4. ${YELLOW}Start Frontend (Terminal 4):${NC}"
echo -e "   cd frontend && npm start"

echo -e "\n5. ${YELLOW}Connect Wallet:${NC}"
echo -e "   - Open http://localhost:3000"
echo -e "   - Add custom RPC in MetaMask: http://127.0.0.1:8545"
echo -e "   - Chain ID: 31337"
echo -e "   - Click 'Connect Wallet'"

echo -e "\n${BLUE}Resources:${NC}"
echo -e "  - README: README.md"
echo -e "  - Smart Contract Docs: docs/SMART_CONTRACT.md"
echo -e "  - API Docs: docs/API.md"
echo -e "  - Deployment Guide: docs/DEPLOYMENT.md"

echo -e "\n${GREEN}Happy coding! 🚀${NC}\n"
