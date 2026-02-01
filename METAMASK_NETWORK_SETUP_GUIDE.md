# 🦊 MetaMask Network Setup - Step by Step

## Quick Setup Checklist

Copy these values and follow the steps below:

```
Network Name:    Hardhat Local
RPC URL:         http://127.0.0.1:8545
Chain ID:        31337
Currency Symbol: ETH
Block Explorer:  (leave blank)
```

---

## 📋 Step-by-Step Visual Guide

### Step 1: Open MetaMask

1. Click the **MetaMask extension icon** in your browser toolbar
2. You should see the MetaMask popup window

```
┌─────────────────────────────┐
│  🦊 MetaMask                │
│  ─────────────────────────  │
│  Account 1                  │
│  0xf39Fd6e...2266           │
│  ─────────────────────────  │
│  Connected to: Ethereum ... │
└─────────────────────────────┘
```

---

### Step 2: Click Network Dropdown

1. Look at the **top-left** of MetaMask
2. You'll see a **network name** (probably "Ethereum Mainnet" or similar)
3. **Click on it** to open the network selector

```
┌──────────────────────────┐
│ ▼ Ethereum Mainnet       │  ← Click here
├──────────────────────────┤
│ Sepolia                  │
│ Goerli                   │
│ Localhost 8545 (maybe)   │
│ ──────────────────────   │
│ Add network              │  ← Click this if Hardhat not listed
└──────────────────────────┘
```

---

### Step 3: Add Custom Network

**If you see "Hardhat Local" listed:**
- Just click it to select it ✅

**If you DON'T see it:**
1. Scroll down to see **"Add network"** option
2. Click **"Add network"** or **"Add a custom network"**

```
┌──────────────────────────────────┐
│  Add a custom network            │
├──────────────────────────────────┤
│ Network name     [____________]  │
│ RPC URL          [____________]  │
│ Chain ID         [____________]  │
│ Currency symbol  [____________]  │
│ Block explorer   [____________]  │
│                                  │
│  [Cancel]  [Save]                │
└──────────────────────────────────┘
```

---

### Step 4: Fill in Network Details

**Copy and paste these exact values:**

| Field | Value |
|-------|-------|
| **Network name** | `Hardhat Local` |
| **RPC URL** | `http://127.0.0.1:8545` |
| **Chain ID** | `31337` |
| **Currency symbol** | `ETH` |
| **Block explorer** | *(leave blank)* |

**Example of completed form:**
```
┌──────────────────────────────────────────┐
│ Network name: [Hardhat Local          ] │
├──────────────────────────────────────────┤
│ RPC URL:      [http://127.0.0.1:8545    ] │
├──────────────────────────────────────────┤
│ Chain ID:     [31337                  ] │
├──────────────────────────────────────────┤
│ Currency:     [ETH                    ] │
├──────────────────────────────────────────┤
│ Block expl:   [                       ] │
│                                          │
│    [Cancel]              [Save]          │
└──────────────────────────────────────────┘
```

---

### Step 5: Click Save

1. Double-check all values are correct
2. Click **"Save"** button
3. MetaMask should confirm the network was added

```
✅ Network added successfully!
   You can now switch to "Hardhat Local"
```

---

### Step 6: Switch to Hardhat Local

1. Click the **network dropdown** again (top-left)
2. Select **"Hardhat Local"** from the list
3. You should see it's now active

```
┌─────────────────────────┐
│ ✓ Hardhat Local         │  ← Now selected
│   Ethereum Mainnet      │
│   Sepolia               │
│   Goerli                │
└─────────────────────────┘
```

---

## 💰 Import Test Account (Optional but Recommended)

If you want to test with 10,000 ETH on the local network:

### Account #0 Details:
```
Address:     0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
Private Key: 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
Balance:     10,000 ETH (on Hardhat Local)
```

### Import Steps:

1. Click **account icon** (top-right in MetaMask)
2. Click **"Import Account"**
3. Paste the **private key** in the field
4. Click **"Import"**
5. The account will appear with 10,000 ETH balance

```
┌─────────────────────────────────┐
│ Import Account                  │
├─────────────────────────────────┤
│ Paste private key:              │
│ [0xac0974bec39a17...     ] │
│                                 │
│          [Import]               │
└─────────────────────────────────┘
```

---

## ✅ Verification

After setup, verify everything works:

1. ✅ MetaMask shows "Hardhat Local" network
2. ✅ Network dropdown shows Chain ID: 31337
3. ✅ Account shows connected status
4. ✅ Visit http://localhost:3000
5. ✅ Click "Connect MetaMask" button
6. ✅ MetaMask shows connection request
7. ✅ Approve the connection
8. ✅ App shows your address and ETH balance

---

## 🚨 Common Issues & Troubleshooting

### RPC URL Connection Issues

**If you see red error on RPC URL field:**

1. **Make sure Hardhat node is running:**
   ```bash
   cd "d:\Blockchain based Cloud File Sharing System\contracts"
   npx hardhat node
   ```
   You should see: `Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/`

2. **Use the correct RPC URL format:**
   - **`http://localhost:8545`** ← **Windows recommended** ✅
   - `http://127.0.0.1:8545` ← Alternative if localhost fails
   - `http://[::1]:8545` ← IPv6 option

3. **Windows-specific troubleshooting:**
   - Windows Firewall might block port 8545
   - Try `http://localhost:8545` first (most reliable)
   - If that fails, use `http://127.0.0.1:8545`
   - Or add Node.js to Windows Firewall exceptions

### Other Issues

| Issue | Solution |
|-------|----------|
| Chain ID doesn't match | Use exactly `31337` (not `0x7a69`) |
| Network won't save | Verify all fields filled, restart browser |
| "Cannot reach network" error | Hardhat node crashed - restart: `npx hardhat node` |
| Works then stops working | Hardhat node stopped - restart it |
| Port shows as blocked | Check Windows Firewall settings |

### Test Port Accessibility (PowerShell)

**To verify port 8545 is open and working:**
```powershell
Test-NetConnection localhost -Port 8545
# Should show: TcpTestSucceeded : True
```

---

## 📱 On Different Browsers

### Chrome/Edge/Brave:
1. Click extension icon (top-right)
2. Find MetaMask in the list
3. Click it to open MetaMask

### Firefox:
1. Click puzzle piece icon (top-right)
2. Find MetaMask
3. Click it to open

### Safari:
1. Click Safari menu → Preferences → Extensions
2. Enable MetaMask if not enabled
3. Click the extension icon in toolbar

---

## 🎯 What's Next?

After MetaMask is configured:

1. **Open the app**: http://localhost:3000
2. **Click "Connect MetaMask"** button
3. **Approve the connection** in MetaMask popup
4. **Start uploading files!**

---

## 💡 Tips

- ⚡ **Fast**: Everything runs locally, no gas fees
- 🔄 **Easy**: Switch accounts anytime in MetaMask
- 🧪 **Testing**: Use the 10,000 ETH test funds freely
- 📝 **Safe**: Local development, nothing on mainnet

---

**Need help?** See [METAMASK_SETUP.md](METAMASK_SETUP.md) for troubleshooting.

**Ready?** Open MetaMask and follow Step 1 above! 🚀
