# 🔧 MetaMask RPC Connection - Troubleshooting Guide

## ⚠️ Problem
MetaMask error: "Could not fetch chain ID. Is your RPC URL correct?"

This means Hardhat is running, but MetaMask **cannot reach it from your browser**.

---

## ✅ Quick Fixes (Try in Order)

### Fix #1: Start Fresh Hardhat Node (MOST COMMON FIX)

Even though Hardhat node appears running, it may be stuck. Kill it and restart:

**Step 1: Kill the current Hardhat node**
```powershell
# In PowerShell
taskkill /F /IM node.exe
```

**Step 2: Wait 2 seconds**
```powershell
Start-Sleep -Seconds 2
```

**Step 3: Start Hardhat node fresh**
```powershell
cd "d:\Blockchain based Cloud File Sharing System\contracts"
npx hardhat node
```

You should see:
```
Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/
```

**Then in MetaMask, use RPC URL:**
```
http://127.0.0.1:8545
```

---

### Fix #2: Try Alternative RPC URLs

If Fix #1 doesn't work, try these in MetaMask (one at a time):

```
http://127.0.0.1:8545          ← Try this first
http://localhost:8545           ← If above fails
http://[::1]:8545              ← IPv6 option
http://0.0.0.0:8545            ← All interfaces
```

---

### Fix #3: Windows Firewall

Windows Firewall may be blocking port 8545:

**Option A: Check Firewall Status**
```powershell
Get-NetFirewallProfile | Select-Object Name, Enabled
```

**Option B: Temporarily Disable Firewall (Dev Only)**
```powershell
Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled $False
```

**Option C: Add Node.js Exception**
```powershell
New-NetFirewallRule -DisplayName "Node.js 8545" -Direction Inbound -Action Allow -Protocol TCP -LocalPort 8545
```

Re-enable firewall after testing:
```powershell
Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled $True
```

---

### Fix #4: Test Port Connectivity

**Verify port 8545 is accessible:**
```powershell
Test-NetConnection -ComputerName 127.0.0.1 -Port 8545
Test-NetConnection -ComputerName localhost -Port 8545
```

Both should show: `TcpTestSucceeded : True`

---

### Fix #5: Browser Settings

Some browsers have issues with localhost:

1. **Clear MetaMask Cache:**
   - Click MetaMask extension
   - Settings → Advanced → Clear activity and cache data
   - Refresh browser

2. **Try Different Browser:**
   - Try Chrome, Edge, Firefox, or Brave
   - One of them usually works

3. **Disable Browser Extensions:**
   - Temporarily disable VPN, proxy, or security extensions
   - They might be blocking localhost connections

---

## 🔍 Advanced Diagnostics

### Check if Hardhat is Actually Running

```powershell
# Check if something is listening on port 8545
netstat -ano | findstr :8545
```

Should show something like:
```
TCP    127.0.0.1:8545    0.0.0.0:0    LISTENING    12345
```

If nothing shows up, Hardhat isn't running properly.

### Check if Port is Actually Open

```powershell
(New-Object System.Net.Sockets.TcpClient).Connect("127.0.0.1", 8545)
# No error = port is open
```

### Test RPC Directly with curl

```powershell
curl -X POST http://127.0.0.1:8545 `
  -H "Content-Type: application/json" `
  -d '{"jsonrpc":"2.0","method":"eth_chainId","params":[],"id":1}'
```

You should get back something like:
```json
{"jsonrpc":"2.0","result":"0x7a69","id":1}
```

---

## 📋 Complete Restart Procedure

If all else fails, do a complete restart:

**Step 1: Kill all Node processes**
```powershell
taskkill /F /IM node.exe
Start-Sleep -Seconds 3
```

**Step 2: Close browser completely**
- Close all browser windows
- Wait 5 seconds

**Step 3: Start Hardhat fresh**
```powershell
cd "d:\Blockchain based Cloud File Sharing System\contracts"
npx hardhat node
```

Wait for:
```
Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/
```

**Step 4: In NEW browser window:**
- Open MetaMask
- Network dropdown → Add network
- RPC URL: `http://127.0.0.1:8545`
- Chain ID: `31337`
- Click Save

---

## ✅ Verification

After applying a fix, verify with these steps:

1. ✅ Hardhat shows "Started HTTP and WebSocket JSON-RPC server"
2. ✅ Port test shows `TcpTestSucceeded : True`
3. ✅ curl returns valid JSON response
4. ✅ MetaMask network saves without red error
5. ✅ Open http://localhost:3000
6. ✅ Click "Connect MetaMask" - should work!

---

## 🎯 Final RPC URL to Use

After fixing, use **one of these** in MetaMask:

| URL | When to Use |
|-----|------------|
| `http://127.0.0.1:8545` | **Recommended** - most reliable |
| `http://localhost:8545` | If above doesn't work |
| `http://[::1]:8545` | IPv6 systems |

---

## 💡 Pro Tips

- **Don't use:** `localhost:8545` without `http://`
- **Don't use:** `127.0.0.1` (need `http://` prefix)
- **Always use:** Full URL like `http://127.0.0.1:8545`
- **Port 8545:** Don't change this - it's standard for Hardhat
- **Keep node running:** Leave Hardhat terminal open while using app

---

## Still Not Working?

Try this nuclear option:

```powershell
# Kill everything
taskkill /F /IM node.exe

# Remove node_modules and reinstall
cd "d:\Blockchain based Cloud File Sharing System\contracts"
Remove-Item -Recurse -Force node_modules
npm install

# Start fresh
npx hardhat node
```

Then MetaMask: `http://127.0.0.1:8545`

---

**📞 If still stuck:** Check that:
1. ✅ Hardhat terminal shows "Started HTTP and WebSocket..."
2. ✅ No firewall blocking port 8545
3. ✅ No VPN/proxy interfering
4. ✅ Browser not blocking localhost connections
5. ✅ MetaMask has correct RPC URL and Chain ID (31337)
