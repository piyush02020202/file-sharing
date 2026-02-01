# Windows Setup Script for BCFS Local Development

Write-Host "🚀 BCFS Local Development Setup" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# Check prerequisites
Write-Host "`nChecking prerequisites..." -ForegroundColor Cyan

$node = Get-Command node -ErrorAction SilentlyContinue
if (-not $node) {
    Write-Host "❌ Node.js not found. Please install Node.js 16+" -ForegroundColor Red
    exit 1
}

$npm = Get-Command npm -ErrorAction SilentlyContinue
if (-not $npm) {
    Write-Host "❌ npm not found. Please install npm." -ForegroundColor Red
    exit 1
}

Write-Host "✓ Node.js $(node --version)" -ForegroundColor Green
Write-Host "✓ npm $(npm --version)" -ForegroundColor Green

# Create .env from example
Write-Host "`nSetting up environment..." -ForegroundColor Cyan
if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "✓ Created .env file" -ForegroundColor Green
} else {
    Write-Host "⚠ .env already exists" -ForegroundColor Yellow
}

# Install root dependencies
Write-Host "`nInstalling root dependencies..." -ForegroundColor Cyan
npm install | Out-Null
Write-Host "✓ Root dependencies installed" -ForegroundColor Green

# Install contracts dependencies
Write-Host "`nSetting up smart contracts..." -ForegroundColor Cyan
Push-Location contracts
npm install | Out-Null
npm run compile | Out-Null
Write-Host "✓ Smart contracts compiled" -ForegroundColor Green
Pop-Location

# Install backend dependencies
Write-Host "`nSetting up backend..." -ForegroundColor Cyan
Push-Location backend
npm install | Out-Null
Write-Host "✓ Backend dependencies installed" -ForegroundColor Green
Pop-Location

# Install frontend dependencies
Write-Host "`nSetting up frontend..." -ForegroundColor Cyan
Push-Location frontend
npm install | Out-Null
Write-Host "✓ Frontend dependencies installed" -ForegroundColor Green
Pop-Location

# Print next steps
Write-Host "`n================================" -ForegroundColor Green
Write-Host "✓ Setup Complete!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

Write-Host "`nNext Steps:" -ForegroundColor Cyan
Write-Host "`n1. Start Hardhat Network (PowerShell 1):" -ForegroundColor Yellow
Write-Host "   cd contracts; npx hardhat node"

Write-Host "`n2. Deploy Smart Contract (PowerShell 2):" -ForegroundColor Yellow
Write-Host "   cd contracts; npm run contracts:deploy:localhost"
Write-Host "   (Copy the contract address and update .env)"

Write-Host "`n3. Start Backend (PowerShell 3):" -ForegroundColor Yellow
Write-Host "   cd backend; npm run dev"

Write-Host "`n4. Start Frontend (PowerShell 4):" -ForegroundColor Yellow
Write-Host "   cd frontend; npm start"

Write-Host "`n5. Connect Wallet:" -ForegroundColor Yellow
Write-Host "   - Open http://localhost:3000"
Write-Host "   - Add custom RPC in MetaMask: http://127.0.0.1:8545"
Write-Host "   - Chain ID: 31337"
Write-Host "   - Click 'Connect Wallet'"

Write-Host "`nResources:" -ForegroundColor Cyan
Write-Host "  - README: README.md"
Write-Host "  - Smart Contract Docs: docs/SMART_CONTRACT.md"
Write-Host "  - API Docs: docs/API.md"
Write-Host "  - Deployment Guide: docs/DEPLOYMENT.md"

Write-Host "`nHappy coding! 🚀`n" -ForegroundColor Green
