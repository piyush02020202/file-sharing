# 🚀 BCFS - Ready to Run

All dependencies have been installed and the project is **ready to launch**!

## ✅ Installation Status

- ✓ Root dependencies installed
- ✓ Smart contracts compiled successfully
- ✓ Backend dependencies installed
- ✓ Frontend dependencies installed
- ✓ Project structure verified

## 📋 Quick Start Checklist

### Step 1: Start Blockchain Network

```powershell
cd "d:\Blockchain based Cloud File Sharing System\contracts"
npx hardhat node
```

**Expected Output:**
```
Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/
Accounts
========
Account #0: 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 (10000 ETH)
...
```

✅ Keep this terminal open!

---

### Step 2: Deploy Smart Contract

**In a NEW PowerShell window:**

```powershell
cd "d:\Blockchain based Cloud File Sharing System\contracts"
npx hardhat run scripts/deploy.js --network localhost
```

**Expected Output:**
```
Deploying FileSharing contract...
FileSharing deployed to: 0x5FbDB2315678afccb333f8a9c45b9dd5d99b934c9
Add this to your .env.local:
REACT_APP_CONTRACT_ADDRESS=0x5FbDB2315678afccb333f8a9c45b9dd5d99b934c9
```

✅ **Save the contract address!** You'll need it in Step 3.

---

### Step 3: Create `.env` File

**In the root directory** (`d:\Blockchain based Cloud File Sharing System\`):

Create or edit `.env`:

```
REACT_APP_RPC_URL=http://127.0.0.1:8545
REACT_APP_CHAIN_ID=31337
REACT_APP_CONTRACT_ADDRESS=0x5FbDB2315678afccb333f8a9c45b9dd5d99b934c9
REACT_APP_IPFS_GATEWAY_URL=http://127.0.0.1:8080/ipfs/
REACT_APP_BACKEND_URL=http://localhost:5000
IPFS_API_URL=http://127.0.0.1:5001
BACKEND_PORT=5000
NODE_ENV=development
```

---

### Step 4: Start Backend API

**In a NEW PowerShell window:**

```powershell
cd "d:\Blockchain based Cloud File Sharing System\backend"
npm run dev
```

**Expected Output:**
```
🚀 Backend running on http://localhost:5000
Contract Address: 0x5FbDB2315678afccb333f8a9c45b9dd5d99b934c9
RPC: http://127.0.0.1:8545
```

✅ Keep this terminal open!

---

### Step 5: Start Frontend

**In a NEW PowerShell window:**

```powershell
cd "d:\Blockchain based Cloud File Sharing System\frontend"
npm start
```

**Expected Output:**
```
webpack compiled with 1 warning
Compiled successfully!

Local:   http://localhost:3000
```

✅ Browser should open automatically!

---

### Step 6: Configure MetaMask

1. **Add Custom Network:**
   - Network Name: `Hardhat Local`
   - RPC URL: `http://127.0.0.1:8545`
   - Chain ID: `31337`
   - Currency Symbol: `ETH`

2. **Import Test Account** (optional):
   - Private Key: `0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80`
   - Account: `0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266`
   - Balance: 10,000 ETH

---

### Step 7: Connect Wallet & Start Using!

1. Open http://localhost:3000 in your browser
2. Click **"Connect Wallet"**
3. Select your MetaMask account
4. Upload a test file!

---

## 🧪 Test the System

### Upload a File
1. Click "Select File" and choose any file
2. Optionally give it a name
3. Choose public/private
4. Click "Upload to IPFS & Blockchain"
5. Wait for transaction to complete

### Share with Another Account
1. In MetaMask, add another account
2. Copy its address
3. In your file list, click "Share"
4. Paste the address
5. Confirm the transaction

### Access from Shared Account
1. Switch to the shared account in MetaMask
2. Your file should appear in "Your Files"

---

## 📊 System Architecture

```
┌─────────────────────────────────────────┐
│  React Frontend (Port 3000)             │
│  - Upload files                         │
│  - Manage permissions                   │
│  - Connect MetaMask wallet              │
└──────────┬──────────────────────────────┘
           │ HTTP
┌──────────▼──────────────────────────────┐
│  Express Backend (Port 5000)            │
│  - IPFS file upload                     │
│  - Contract interaction                 │
│  - REST API endpoints                   │
└──────────┬──────────────────────────────┘
           │ ethers.js
┌──────────▼──────────────────────────────┐
│  Hardhat Network (Port 8545)            │
│  - FileSharing Smart Contract           │
│  - Access control & permissions         │
│  - Event logging                        │
└──────────┬──────────────────────────────┘
           │
┌──────────▼──────────────────────────────┐
│  IPFS Storage                           │
│  - File content storage                 │
│  - Content ID (CID) generation          │
└─────────────────────────────────────────┘
```

---

## 🔧 Troubleshooting

### Error: "Cannot connect to localhost:8545"
**Solution:** Make sure Hardhat node (Step 1) is running
```powershell
# In contracts directory
npx hardhat node
```

### Error: "Contract not found"
**Solution:** Deploy the contract first (Step 2) and update `.env`

### Error: "MetaMask chain mismatch"
**Solution:** Verify MetaMask chain ID is `31337`

### Error: "IPFS connection failed"
**Solution:** This is normal if no local IPFS is running. Files still upload to blockchain.

### Frontend shows blank page
**Solution:** Check browser console (F12) for errors. Ensure backend is running.

---

## 📚 Documentation Files

| File | Purpose |
|------|---------|
| [README.md](README.md) | Full project overview |
| [INDEX.md](INDEX.md) | Documentation index |
| [docs/SMART_CONTRACT.md](docs/SMART_CONTRACT.md) | Contract details |
| [docs/API.md](docs/API.md) | Backend API reference |
| [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md) | Production deployment |
| [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) | Completion report |

---

## 🎯 What's Next?

### Explore the Code
- Smart Contract: `contracts/src/FileSharing.sol`
- Backend: `backend/server.js`
- Frontend: `frontend/src/App.js`

### Run Tests
```powershell
cd contracts
npm run contracts:test
```

### Customize
- Edit contract in `contracts/src/FileSharing.sol`
- Add API endpoints in `backend/server.js`
- Modify UI in `frontend/src/components/`

---

## 🎉 You're All Set!

**All systems are ready. Follow the steps above and you'll have a fully functional blockchain-based file sharing system running on your machine!**

### Need Help?
1. Check the troubleshooting section above
2. Review relevant documentation
3. Check browser console (F12) for errors
4. Verify all 5 terminals are open and running

**Happy coding! 🚀**

---

**Last Updated:** January 31, 2026  
**Status:** ✅ Ready to Run  
**Version:** 1.0.0
