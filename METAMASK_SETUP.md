# 🦊 MetaMask Setup Guide

Your blockchain file sharing system is fully integrated with **MetaMask**! Follow these steps to get started.

## 📱 Installation

### Step 1: Install MetaMask

1. **Visit MetaMask website**: https://metamask.io/
2. **Click "Download"** and select your browser (Chrome, Firefox, Edge, Safari)
3. **Add the extension** to your browser
4. **Create or import wallet**:
   - New users: Create a new wallet and save the seed phrase securely
   - Existing users: Import your existing wallet with seed phrase

> ⚠️ **IMPORTANT**: Never share your seed phrase or private keys!

---

## 🔧 Configure Hardhat Local Network

### Option A: Manual Configuration (If using local Hardhat)

1. **Open MetaMask** and click the network dropdown (top-left)
2. **Click "Add Network"** (or "Add a custom network")
3. **Fill in the following details**:

```
Network Name: Hardhat Local
RPC URL: http://127.0.0.1:8545
Chain ID: 31337
Currency Symbol: ETH
Block Explorer: (leave blank)
```

4. **Click "Save"**
5. **MetaMask should now show "Hardhat Local"** in the network dropdown

### Option B: Auto-Import (Recommended)

If MetaMask detects the local network, it will automatically offer to add it when you click "Connect MetaMask" in the app.

---

## 💰 Import Test Account (Local Development Only)

If you're using the local Hardhat network:

1. **Open MetaMask**
2. **Click account icon** (top-right)
3. **Click "Import Account"**
4. **Paste this private key** (Account #0 from Hardhat):
   ```
   0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
   ```
5. **Click "Import"**
6. **Your account will show 10,000 ETH** for testing

> ⚠️ These are test accounts - NEVER use on mainnet!

---

## 🚀 Using MetaMask with BCFS

### Step 1: Launch the App

1. Open http://localhost:3000 in your browser
2. You should see: **"🦊 Connect MetaMask"** button

### Step 2: Connect Your Wallet

1. **Click "Connect MetaMask"**
2. **MetaMask popup appears** - Review the connection request
3. **Click "Next"** (if prompted about which accounts to share)
4. **Click "Connect"** to authorize

### Step 3: Verify Connection

After connecting, you should see:
- ✅ Your wallet address (shortened: `0x1234...5678`)
- ✅ Current network (should be "Hardhat Local" or your selected network)
- ✅ Your ETH balance
- ✅ A "Disconnect" button

### Step 4: Upload & Share Files

1. **Select a file** to upload
2. **Choose privacy level**: Public or Private
3. **Click "Upload to IPFS & Blockchain"**
4. **Confirm the transaction** in MetaMask when prompted
5. **Wait for confirmation** (~15 seconds)

---

## 📋 Common Tasks

### ✅ Switch Networks

If you see a warning about being on the wrong network:
1. Click **"Switch Network"** button in the wallet area
2. MetaMask will automatically switch to the correct network
3. Alternatively, manually select the network from MetaMask dropdown

### ✅ Share a File with Another Address

1. In your file list, click **"Share"** on a file
2. **Paste the wallet address** of who you want to share with
3. **Click "Confirm"**
4. **Approve the transaction** in MetaMask
5. The other account can now access your file

### ✅ Revoke Access

1. Find the file in your list
2. Click **"Revoke Access"** next to a shared address
3. **Approve** the transaction in MetaMask

### ✅ Switch Accounts

1. **Open MetaMask** wallet selector (icon in top-right)
2. **Select a different account**
3. The app will automatically reload with the new account's files

---

## 🔐 Security Tips

| ✅ DO | ❌ DON'T |
|------|---------|
| ✅ Keep MetaMask secure | ❌ Share your seed phrase |
| ✅ Use strong password | ❌ Store keys in plain text |
| ✅ Lock MetaMask when away | ❌ Use on public computers |
| ✅ Review transaction details | ❌ Accept unexpected requests |
| ✅ Verify contract addresses | ❌ Connect to untrusted sites |

---

## 🚨 Troubleshooting

### "MetaMask is not installed"
**Solution**: Install MetaMask from https://metamask.io/

### "Wrong Network" Error
**Solution**: 
1. Click "Switch Network" button, OR
2. Manually select "Hardhat Local" from MetaMask dropdown

### Transaction Fails / Pending
**Solution**:
1. Check gas price in MetaMask (should be 1 Gwei on local)
2. Ensure you have ETH balance
3. Wait for Hardhat node to process
4. If stuck, refresh page and try again

### Can't See Imported Account Balance
**Solution**:
1. Make sure Hardhat node is running
2. Account #0 receives the 10,000 ETH automatically
3. Other accounts need to be sent ETH from Account #0

### "Cannot Connect to localhost:8545"
**Solution**:
1. Verify Hardhat node is running: `npx hardhat node`
2. Check RPC URL in MetaMask: `http://127.0.0.1:8545`
3. Ensure port 8545 isn't blocked by firewall

---

## 📚 Useful Links

- **MetaMask Help**: https://support.metamask.io/
- **Hardhat Docs**: https://hardhat.org/
- **Ethereum Basics**: https://ethereum.org/en/learn/
- **Smart Contract Security**: https://docs.soliditylang.org/en/latest/security-considerations.html

---

## ✅ Complete Setup Checklist

- [ ] MetaMask installed
- [ ] Account created/imported
- [ ] Hardhat Local network added
- [ ] Connected to app
- [ ] Wallet address visible
- [ ] ETH balance showing
- [ ] Able to upload a file
- [ ] Able to share with another account

---

**🎉 You're all set! Happy secure file sharing!**

For more help, see the main [QUICKSTART.md](QUICKSTART.md) or [README.md](README.md).
