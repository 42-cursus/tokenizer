# tokenizer

> ERC-20 token with capped supply and multisig-controlled minting.

42 school project (cursus).

## Overview

This repository contains a 42 "Tokenizer" project implementation: a custom ERC-20 token (`PieceOr42`) and a multisig mint controller (`OrdreForgerons42`).

The subject requirements are in `tokenizer.txt` (also available as `tokenizer.en.subject.pdf`).

**Project deliverables (per subject):**
- Smart contract code in `code/`
- Deployment notes in `deployment/`
- Documentation in `documentation/`

### Tech Stack

| Component        | Technology             |
| ---------------- | ---------------------- |
| **Language**     | Solidity ^0.8.27       |
| **Libraries**    | OpenZeppelin Contracts |
| **Standard**     | ERC-20                 |
| **Target chain** | Ethereum Sepolia       |

## Structure

```
.
├── code/                          Smart contract source
│   ├── PieceOr42.sol              ERC-20 token (PO42)
│   └── MintMultisig42.sol         Multisig mint controller
├── deployment/                    Deployment guide
│   └── how-to-deploy.md
├── documentation/                 Project documentation
│   ├── glossary.md                Solidity/EVM glossary
│   ├── multisig.md                Multisig architecture
│   └── token.md                   Token specification
├── tokenizer.en.subject.pdf       Original subject PDF
└── tokenizer.txt                  Subject plain-text extract
```

## Build / Setup

### Requirements

- Solidity compiler (0.8.27+)
- EVM wallet (e.g. MetaMask) with Sepolia ETH for deployment
- Basic Solidity / EVM knowledge

## Usage

1. Deploy `PieceOr42` with a recipient address and an initial owner (multisig or EOA).
2. Deploy `OrdreForgerons42` with owner list, required confirmations, and token address.
3. Transfer token ownership to the multisig via `transferOwnership()`.
4. Submit and approve mint requests through the multisig.

See `deployment/how-to-deploy.md` for a detailed walkthrough.

## Documentation

- [Glossary (Solidity/EVM)](documentation/glossary.md)
- [Token spec: PieceOr42](documentation/token.md)
- [Multisig: OrdreForgerons42](documentation/multisig.md)

## Deployed Contracts (testnet)

- **Network:** Ethereum Sepolia testnet

- **PieceOr42 (ERC‑20 token)**
  - Address: `0xcaABb25590183CE06Ec1E663C4E25B99719Fa14a`
  - Explorer: *[Blockscout](https://eth-sepolia.blockscout.com/address/0xcaABb25590183CE06Ec1E663C4E25B99719Fa14a?tab=contract_code)*

- **OrdreForgerons42 (multisig)**
  - Address: `0xBB17f3462463d0C244F8590D18918d940F9f7529`
  - Explorer: *[Blockscout](https://eth-sepolia.blockscout.com/address/0xBB17f3462463d0C244F8590D18918d940F9f7529?tab=contract)*

## License

This project is part of the 42 School curriculum.
