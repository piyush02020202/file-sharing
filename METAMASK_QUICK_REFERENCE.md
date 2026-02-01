# 🦊 MetaMask Quick Reference

## Current Setup Status
| Component | Status | Port |
|-----------|--------|------|
| Frontend | ✅ Running | 3000 |
| Backend | ✅ Running | 5000 |
| Contract | ✅ Deployed | - |
| MetaMask | ✅ Integrated | - |

---

## 🎯 Quick Start (3 Steps)

### 1️⃣ Install MetaMask
Download: https://metamask.io/

### 2️⃣ Add Hardhat Network
| Setting | Value |
|---------|-------|
| Network Name | Hardhat Local |
| RPC URL | `http://127.0.0.1:8545` |
| Chain ID | `31337` |
| Currency | ETH |

### 3️⃣ Connect & Use
1. Open http://localhost:3000
2. Click "Connect MetaMask"
3. Approve connection
4. Start sharing files!

---

## 💰 Test Account (Local Dev)

**Account #0** (10,000 ETH)
```
Address:    0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
Private Key: 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
```

---

## 🔧 Configuration Variables

```env
REACT_APP_RPC_URL=http://127.0.0.1:8545
REACT_APP_CHAIN_ID=31337
REACT_APP_CONTRACT_ADDRESS=0x5FbDB2315678afecb367f032d93F642f64180aa3
REACT_APP_BACKEND_URL=http://localhost:5000
```

---

## ⚡ Common Actions

### Connect Wallet
1. Click "Connect MetaMask" button
2. Approve in MetaMask popup

### Switch Network (if wrong)
1. Click "Switch Network" button
2. MetaMask auto-switches to Hardhat Local

### Switch Account
1. Change account in MetaMask
2. App automatically updates

### Upload File
1. Select file
2. Choose privacy (Public/Private)
3. Click "Upload to IPFS & Blockchain"
4. Approve transaction in MetaMask

### Share File
1. Click "Share" on file
2. Paste recipient address
3. Confirm transaction

---

## 🆘 Quick Troubleshooting

| Issue | Solution |
|-------|----------|
| MetaMask not found | Install from metamask.io |
| Wrong network | Click "Switch Network" or manually select in MetaMask |
| Can't see balance | Ensure Hardhat node is running |
| Connection timeout | Check if http://127.0.0.1:8545 is accessible |
| Transaction stuck | Refresh and try again |

---

## 📞 Support

- **MetaMask Help**: https://support.metamask.io/
- **Full Setup Guide**: See [METAMASK_SETUP.md](METAMASK_SETUP.md)
- **Integration Details**: See [METAMASK_INTEGRATION.md](METAMASK_INTEGRATION.md)

---

## ✅ Feature Checklist

- [x] MetaMask installation detection
- [x] Wallet connection/disconnection
- [x] Account switching support
- [x] Network validation
- [x] Auto network switching
- [x] Balance display
- [x] Error handling
- [x] Mobile responsive
- [x] Security checks
- [x] Documentation

---

**Ready to use! Visit http://localhost:3000 and connect your MetaMask wallet** 🚀
