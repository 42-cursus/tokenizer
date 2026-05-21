# How to deploy our Token

## Deploy with Remix

### 1. Create files in Remix

1. Go to `https://remix.ethereum.org/`.
2. Create two files or import the `code` folder:
   - `PieceOr42.sol`
   - `OrdreForgerons42.sol`
3. Copy/paste the contents from `code/PieceOr42.sol` and `code/OrdreForgerons42.sol`.

### 2. Compile

Use Solidity compiler `0.8.27` (matching the pragma).

### 3. Connect to the testnet

1. Go to the **Deploy & Run Transactions** tab.
2. Set **Environment** to `Browser Extension` (MetaMask).
3. In MetaMask, select the **Sepolia** network (or another EVM testnet) and an account with test ETH.

### 4. Deploy PieceOr42

1. In **Contract**, select `PieceOr42`.
2. Fill constructor parameters:
   - `recipient`: address that should receive the initial `42.0000 PO42`.
   - `initialOwner`: your EOA address (temporary owner).
3. Ensure `Value` is `0`.
4. Click **Deploy** and confirm the transaction in MetaMask.
5. After the transaction is mined, copy the `PieceOr42` contract address.

### 5. Deploy OrdreForgerons42

1. In **Contract**, select `OrdreForgerons42`.
2. Fill constructor parameters:
   - `_owners`: list of owner EOAs participating in the multisig.
   - `_requiredConfirmations`: threshold (e.g. `2` for a 2-of-N multisig).
   - `_token`: the address of the deployed `PieceOr42` contract.
3. Click **Deploy** and confirm the transaction.
4. Copy the `OrdreForgerons42` contract address.

### 6. Transfer token ownership to the multisig

1. In **Deployed Contracts**, expand your `PieceOr42` instance.
2. Call `transferOwnership(<ORDRE_FORGERONS_ADDRESS>)` from the current owner EOA.
3. Confirm the transaction in MetaMask.
4. Call `owner()` on `PieceOr42` and verify it returns `<ORDRE_FORGERONS_ADDRESS>`.

From this point on, only the `OrdreForgerons42` multisig can successfully call `PieceOr42.mint`.

## Verify on Etherscan (optional but recommended)

After deployment, you can verify the source code on the testnet explorer (e.g. Sepolia Etherscan) so anyone can read the contracts and interact through the explorer UI.

- Search for the `PieceOr42` and `OrdreForgerons42` addresses.
- Use “Verify and Publish” with compiler `0.8.27` and the corresponding source files.
