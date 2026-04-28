# 42 Tokenizer Project - To-Do List

## Resources & Faucets
- [ ] [BNB Chain Testnet Faucet](https://testnet.binance.org/faucet-smart)
- [ ] [Google Web3 Faucet](https://cloud.google.com/application/web3/faucet)
- [ ] [Sepolia Etherscan](https://sepolia.etherscan.io/)
- [ ] [Hardhat Deployment Guide](https://hardhat.org/docs/guides/deployment#next-steps)
- [ ] [Ethereum Smart Contracts Docs](https://ethereum.org/developers/docs/smart-contracts/)
- [ ] [Solidity Docs](https://docs.soliditylang.org/en/latest/installing-solidity.html#linux-packages)

## Mandatory Part
- [x] Initialize project with Hardhat (in `code/` folder).
- [x] Write ERC20/BEP20 token contract (`Token42.sol`) with "42" in the name.
- [x] Implement token privileges/security features (e.g., Ownable, Mintable).
- [ ] Create expected folder structure: `deployment/` and `documentation/` at the root.
- [ ] Write unit tests for the smart contract (coverage for minting, transfers, ownership).
- [ ] Get testnet funds from a faucet.
- [ ] Configure `hardhat.config.ts` for a public testnet (e.g., BNB Smart Chain Testnet).
- [ ] Write deployment script and move deployment logic to the `deployment/` folder.
- [ ] Deploy the smart contract to the public testnet.
- [ ] Verify the smart contract on the blockchain explorer (BscScan / Etherscan).
- [ ] Add the deployed contract address and network info to the repository.
- [ ] Write the root `README.md` explaining technical choices and reasoning.
- [ ] Write project documentation in the `documentation/` folder (how it works, how to use it, whitepaper).

## Bonus Part
- [ ] Write a Multisig (Multi-signature) wallet smart contract.
- [ ] Integrate the Multisig with the token (e.g., transfer `Token42` ownership to the Multisig contract).
- [ ] Deploy and verify the Multisig contract.
