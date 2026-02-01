# Blockchain-Based Cloud File Sharing System (BCFS)

A decentralized file sharing platform combining Ethereum smart contracts, IPFS storage, Node.js backend, and React frontend.

## 🎯 Features

- **Decentralized Storage**: Files stored on IPFS with content-addressed identifiers
- **Blockchain Access Control**: Smart contract-based file permissions and sharing
- **Wallet Integration**: Connect MetaMask for authentication and transaction signing
- **Public & Private Files**: Choose between public access or selective sharing
- **Access Revocation**: Revoke file access from other users anytime
- **IPFS Gateway**: View files directly from IPFS

## 🏗️ Architecture

```
┌─────────────────────────────────────────────┐
│         React Frontend (Port 3000)          │
│  - MetaMask Wallet Connection               │
│  - File Upload & Management UI              │
│  - Access Control Interface                 │
└────────────────┬────────────────────────────┘
                 │ (HTTP/Web3.js)
┌────────────────▼────────────────────────────┐
│      Node.js Backend (Port 5000)            │
│  - IPFS Integration                         │
│  - Smart Contract Interface                 │
│  - File Metadata Management                 │
└────────────────┬────────────────────────────┘
                 │ (ethers.js)
┌────────────────▼────────────────────────────┐
│      Ethereum Network (Hardhat)             │
│  - FileSharing Smart Contract               │
│  - Access Control & Permissions             │
└────────────────┬────────────────────────────┘
                 │
┌────────────────▼────────────────────────────┐
│      IPFS Storage Network                   │
│  - Distributed File Storage                 │
│  - Content Addressing (CID)                 │
└─────────────────────────────────────────────┘
```

## 🚀 Quick Start

### Prerequisites

- **Node.js** 16+ and npm
- **MetaMask** browser extension
- **Hardhat** (for smart contract development)
- **IPFS** local node or Pinata account (optional)

### Installation

1. **Clone and Setup**

```bash
cd "Blockchain based Cloud File Sharing System"
npm run setup
```

2. **Configure Environment**

```bash
cp .env.example .env
```

Edit `.env` with your settings:

```
REACT_APP_RPC_URL=http://127.0.0.1:8545
REACT_APP_CHAIN_ID=31337
IPFS_API_URL=http://127.0.0.1:5001
BACKEND_PORT=5000
REACT_APP_BACKEND_URL=http://localhost:5000
REACT_APP_IPFS_GATEWAY_URL=http://127.0.0.1:8080/ipfs/
```

### Running Locally

#### 1. Start Hardhat Network

```bash
cd contracts
npx hardhat node
```

This starts a local Ethereum network on `http://127.0.0.1:8545`

#### 2. Deploy Smart Contract (in new terminal)

```bash
cd contracts
npm run contracts:deploy:localhost
```

Save the contract address from the output and update `.env`:

```
REACT_APP_CONTRACT_ADDRESS=0x5FbDB2315678afccb333f8a9c45b9dd5d99b934c9
```

#### 3. Start IPFS (if local node)

```bash
ipfs daemon
```

Or use Pinata/Infura for managed IPFS.

#### 4. Start Backend (in new terminal)

```bash
cd backend
npm install
npm run dev
```

Backend runs on `http://localhost:5000`

#### 5. Start Frontend (in new terminal)

```bash
cd frontend
npm install
npm start
```

Frontend opens on `http://localhost:3000`

#### 6. Connect in MetaMask

1. Add custom RPC: `http://127.0.0.1:8545`
2. Chain ID: `31337`
3. Click "Connect Wallet" in the app

## 📚 API Endpoints

### Health

```
GET /health
```

Response:
```json
{
  "status": "ok",
  "timestamp": "2024-01-31T10:00:00Z",
  "contract": "✓"
}
```

### File Operations

**Get file count**
```
GET /api/files/count
```

**Get file by ID**
```
GET /api/files/:fileId
```

**Upload file**
```
POST /api/files/upload
Content-Type: multipart/form-data

Fields:
- file (binary)
- fileName (string, optional)
- isPublic (boolean, default: false)
```

**Get user's files**
```
GET /api/user/:address/files
```

**Get shared files**
```
GET /api/user/:address/shared
```

**Check access**
```
GET /api/files/:fileId/access/:address
```

## 🔗 Smart Contract

### Core Functions

**Upload File**
```solidity
function uploadFile(
  string _ipfsCID,
  string _fileName,
  uint256 _fileSize,
  bool _isPublic
) external returns (uint256)
```

**Share File**
```solidity
function shareFile(uint256 _fileId, address _sharedWith) external
```

**Revoke Access**
```solidity
function revokeAccess(uint256 _fileId, address _revokeFrom) external
```

**Delete File**
```solidity
function deleteFile(uint256 _fileId) external
```

**Query Functions**
```solidity
function getFile(uint256 _fileId) external view returns (File)
function getUserFiles(address _owner) external view returns (uint256[])
function getSharedWithUser(address _user) external view returns (uint256[])
function canAccessFile(uint256 _fileId, address _user) external view returns (bool)
```

## 🧪 Testing

Run smart contract tests:

```bash
cd contracts
npm run contracts:test
```

## 📦 Deployment

### Testnet (Sepolia)

1. Update `.env`:
```
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/YOUR_INFURA_KEY
PRIVATE_KEY=your_private_key
```

2. Deploy:
```bash
cd contracts
npm run contracts:deploy:sepolia
```

### Mainnet

⚠️ Requires thorough security audit. Not recommended without professional review.

## 🛠️ Tech Stack

- **Smart Contracts**: Solidity 0.8.20, OpenZeppelin
- **Backend**: Node.js, Express.js, ethers.js
- **Frontend**: React 18, Web3.js/ethers.js
- **Storage**: IPFS
- **Testing**: Hardhat, Chai, Ethers
- **Development**: Hardhat, Nodemon

## 📋 Project Structure

```
├── contracts/
│   ├── src/
│   │   └── FileSharing.sol       # Main smart contract
│   ├── test/
│   │   └── FileSharing.test.js   # Contract tests
│   ├── scripts/
│   │   └── deploy.js             # Deployment script
│   └── package.json
├── backend/
│   ├── server.js                 # Express API
│   └── package.json
├── frontend/
│   ├── src/
│   │   ├── App.js
│   │   ├── components/
│   │   │   ├── WalletConnect.js
│   │   │   ├── FileUpload.js
│   │   │   └── FileList.js
│   │   └── index.js
│   ├── public/
│   └── package.json
├── scripts/                       # Utility scripts
├── docs/                          # Documentation
├── .env.example
├── .gitignore
├── hardhat.config.js
└── package.json                  # Root workspace config
```

## 🔒 Security Considerations

⚠️ **Before Production**:
- [ ] Conduct security audit of smart contracts
- [ ] Implement rate limiting on backend
- [ ] Add request signing/verification
- [ ] Use environment variables for secrets
- [ ] Implement access logs
- [ ] Add file encryption for sensitive data
- [ ] Use professional IPFS pinning service (Pinata, Estuary, etc.)

## 🤝 Contributing

1. Fork the repository
2. Create feature branch: `git checkout -b feature/your-feature`
3. Commit changes: `git commit -am 'Add feature'`
4. Push to branch: `git push origin feature/your-feature`
5. Submit pull request

## 📄 License

MIT License - see LICENSE file

## 🆘 Troubleshooting

**MetaMask Connection Issues**
- Ensure custom RPC is added correctly
- Check chain ID matches `31337` for local testing
- Clear MetaMask cache if needed

**IPFS Connection Failed**
- Verify IPFS daemon is running: `ipfs daemon`
- Check IPFS API URL in `.env`
- Try IPFS gateway URL: `https://gateway.ipfs.io`

**Contract Not Found**
- Verify contract address in `.env`
- Ensure smart contract is deployed to the network
- Check RPC URL is correct

## 📞 Support

For issues and questions:
1. Check GitHub Issues
2. Review documentation in `/docs`
3. Check contract ABI and events

---

**Built with ❤️ for decentralized file sharing**
