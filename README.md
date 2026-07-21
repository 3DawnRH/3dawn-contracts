<div align="center">
  <img src="https://3dawn.xyz/logo-mark.png" alt="3Dawn" width="80" />
  <h1>3Dawn Contracts</h1>
  <p><strong>ERC-721 smart contracts for the 3Dawn AI 3D asset marketplace on Robinhood Chain</strong></p>

  [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
  [![Solidity](https://img.shields.io/badge/Solidity-0.8.24-363636.svg)](https://soliditylang.org)
  [![Chain: Robinhood](https://img.shields.io/badge/Chain-Robinhood%20(4663)-00a041.svg)](https://robinhoodchain.blockscout.com)
  [![OpenZeppelin](https://img.shields.io/badge/OpenZeppelin-5.x-4e5ee4.svg)](https://openzeppelin.com/contracts)
</div>

---

## Overview

This repository contains the **ThreeDawnNFT** ERC-721 smart contract — the on-chain backbone of
the [3Dawn](https://3dawn.xyz) AI 3D asset marketplace.

Each 3Dawn NFT represents a unique AI-generated 3D model, stored with an IPFS/HTTP metadata URI
that includes the 3D model files (`.glb`), thumbnail, and OpenSea-compatible attributes.

---

## 🔗 Deployed Contract

| Network | Chain ID | Contract Address |
|---------|----------|-----------------|
| Robinhood Chain Mainnet | 4663 | *(set `VITE_CONTRACT_ADDRESS` after deploy)* |

**Network Details:**

| Parameter | Value |
|-----------|-------|
| RPC URL | `https://rpc.mainnet.chain.robinhood.com` |
| Explorer | [robinhoodchain.blockscout.com](https://robinhoodchain.blockscout.com) |
| Currency | ETH |
| EVM Compatible | ✅ Yes |

Add Robinhood Chain to MetaMask: visit [robinhoodchain.blockscout.com](https://robinhoodchain.blockscout.com) and click **"Add MetaMask"**.

---

## 📄 Contract: ThreeDawnNFT

**Symbol:** `3DWN`
**Standard:** ERC-721 with URI Storage
**Mint fee:** 0 ETH (free) — owner can adjust

### Key Functions

| Function | Access | Description |
|----------|--------|-------------|
| `mint(address to, string tokenURI)` | Public | Mint a new NFT — free by default |
| `setMintFee(uint256 fee)` | Owner only | Update the mint fee |
| `withdraw()` | Owner only | Withdraw accumulated fees |
| `totalSupply()` | View | Total tokens minted so far |
| `tokenURI(uint256 tokenId)` | View | Returns the metadata URI |

### Events

```solidity
event AssetMinted(address indexed creator, uint256 indexed tokenId, string tokenURI);
```

### ABI (key methods)

```json
[
  {
    "name": "mint",
    "type": "function",
    "stateMutability": "payable",
    "inputs": [
      { "name": "to", "type": "address" },
      { "name": "_tokenURI", "type": "string" }
    ],
    "outputs": [{ "name": "tokenId", "type": "uint256" }]
  },
  {
    "name": "totalSupply",
    "type": "function",
    "stateMutability": "view",
    "inputs": [],
    "outputs": [{ "name": "", "type": "uint256" }]
  }
]
```

---

## 🛠️ Development Setup

### Prerequisites

- Node.js ≥ 18
- pnpm or npm

### Install

```bash
git clone https://github.com/3DawnRH/3dawn-contracts.git
cd 3dawn-contracts
npm install
```

### Compile

```bash
npx hardhat compile
```

### Test

```bash
npx hardhat test
```

---

## 🚀 Deployment

### 1. Set environment variables

```bash
cp .env.example .env
```

Fill in:

```env
DEPLOYER_PRIVATE_KEY=0x...   # Wallet with gas on Robinhood Chain
```

> ⚠️ **Never commit your private key.** Use `.env` (gitignored) or a hardware wallet.

### 2. Deploy to Robinhood Chain

```bash
npx hardhat deploy --network robinhoodChain
```

### 3. Verify on Blockscout

```bash
npx hardhat verify --network robinhoodChain <DEPLOYED_ADDRESS>
```

### 4. Set the address in your app

Add the deployed address to your 3dawn-app environment:

```env
VITE_CONTRACT_ADDRESS=0x<your-deployed-address>
```

---

## 🔗 NFT Metadata Format

Each token URI should resolve to a JSON object following the OpenSea metadata standard:

```json
{
  "name": "Robo #1",
  "description": "AI-generated 3D robot minted on 3Dawn",
  "image": "https://3dawn.xyz/api/assets/1/thumbnail",
  "animation_url": "https://3dawn.xyz/api/assets/1/model.glb",
  "attributes": [
    { "trait_type": "Category", "value": "Character" },
    { "trait_type": "Art Style", "value": "Realistic" },
    { "trait_type": "Chain", "value": "Robinhood Chain" }
  ],
  "external_url": "https://3dawn.xyz"
}
```

Metadata is served by the 3Dawn API: `GET https://3dawn.xyz/api/assets/:id/metadata`

---

## 🔐 Security

- Contract uses OpenZeppelin 5.x (audited library)
- Mint is open to any address — no whitelist, no KYC
- Owner (deployer) can only update `mintFee` and `withdraw()` accumulated ETH
- No upgradability — what you see is what gets deployed

Found a vulnerability? See [SECURITY.md](SECURITY.md).

---

## 🤝 Contributing

PRs welcome — especially tests and gas optimizations. See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## 📄 License

MIT — see [LICENSE](LICENSE)

---

<div align="center">
  <a href="https://3dawn.xyz">3dawn.xyz</a> ·
  <a href="https://github.com/3DawnRH/3dawn-app">Web App</a> ·
  <a href="https://github.com/3DawnRH/3dawn-mcp">MCP Server</a> ·
  <a href="https://robinhoodchain.blockscout.com">Explorer</a>
</div>
