# Tokenizer (42 Web3)

![42 School](https://img.shields.io/badge/School%20project-000000?style=for-the-badge&logo=42&logoColor=white)
![Web3](https://img.shields.io/badge/Web3-F7931A?style=for-the-badge&logo=web3dotjs&logoColor=white)
![ERC20](https://img.shields.io/badge/ERC20-376F4F?style=for-the-badge&logo=ethereum&logoColor=white)

![Solidity](https://img.shields.io/badge/Solidity-363636?style=for-the-badge&logo=solidity&logoColor=white)
![Hardhat](https://img.shields.io/badge/Hardhat-FFF100?style=for-the-badge&logo=hardhat&logoColor=black)
![OpenZeppelin](https://img.shields.io/badge/OpenZeppelin-4E5EE4?style=for-the-badge&logo=openzeppelin&logoColor=white)
![BSC](https://img.shields.io/badge/BSC%20Testnet-F3BA2F?style=for-the-badge&logo=binance&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)

> 42 School project: ERC-20 token on BSC with Hardhat

## 🎯 Overview

This 42 school project guides you through creating and deploying an ERC-20 token (`TK42`) on the BNB Smart Chain Testnet using Solidity and Hardhat. The project covers smart contract development, testing, deployment, and documentation.

**Project deliverables:**
- 📝 ERC-20 token contract (OpenZeppelin)
- 🧪 Unit tests with Chai/Ethers
- 🚀 Deployment to BSC Testnet
- 📄 Whitepaper & documentation

## 📦 Tech Stack

| Component | Technology |
|-----------|------------|
| **Language** | Solidity ^0.8.20 |
| **Framework** | Hardhat + TypeScript |
| **Standard** | ERC-20 (OpenZeppelin) |
| **Network** | BSC Testnet |
| **Access** | Ownable (OpenZeppelin) |

## 📋 Quick Nav

- [Requirements](#-requirements)
- [Structure](#-structure)
- [Getting Started](#-getting-started)
- [Docs](#-documentation)

## ⚙️ Requirements

- Node.js (v18+)
- pnpm (or npm)
- BSC Testnet wallet + tBNB
- Basic Solidity knowledge

## 🗂️ Structure

```
code/
├── contracts/     → Solidity contracts (Token42.sol)
├── test/          → Unit tests
├── ignition/      → Deployment modules
└── hardhat.config.ts

deployment/        → Deploy scripts
documentation/     → Whitepaper, guides, security
```

## 🚀 Getting Started

```bash
# Install dependencies
cd code
pnpm install

# Run tests
npx hardhat test

# Deploy to BSC Testnet
npx hardhat run ../deployment/deploy.js --network bsctestnet
```

## 📄 Documentation

- [Whitepaper](documentation/whitepaper.md)
- [Architecture](documentation/architecture.md)
- [Security](documentation/security.md)
- [User Guide](documentation/user-guide.md)
- [Deployment Guide](documentation/deployment-guide.md)

## 📄 License

This project is part of the 42 School curriculum.

---

**Note:** Ensure you have tBNB for gas fees before deploying to BSC Testnet.
