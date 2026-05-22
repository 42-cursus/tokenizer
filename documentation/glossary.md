# Glossary (Solidity / EVM)

## EVM / chains

- **EVM**: Ethereum Virtual Machine. The runtime that executes smart contract bytecode.
- **EVM chain**: a blockchain compatible with the EVM (same execution model: accounts, transactions, gas, EVM bytecode). Examples: Ethereum (Sepolia),  Polygon, Optimism etc..
- **Testnet**: public network using valueless test coins, used to deploy and test without real money.

## Transactions and calls

- **Transaction (tx)**: a signed operation sent by a wallet (EOA) to the network. It can change state, costs gas, and produces a tx hash.
- **Tx hash**: identifier of a transaction; you use it on an explorer (Etherscan) to see status, gas used, logs/events, etc.
- **Call (read)**: an RPC simulation that does not change chain state (typically `view`/`pure`). In Remix these are blue buttons.
- **Receipt**: result object of a mined transaction (success/fail, gas used, logs).
- **Block**: a batch of transactions added to the chain.

## Gas and failures

- **Gas**: unit that measures computation and storage. You pay `gasUsed * gasPrice` in ETH.
- **Gwei**: denomination of ETH equal to 10⁻⁹ ETH (one-billionth). Gas prices are commonly quoted in gwei (e.g. `30 gwei` means 30 × 10⁻⁹ ETH per gas unit).
- **Revert**: abort execution and undo all state changes done in that call.
- **`require(condition, "reason")`**: if `condition` is false, execution reverts and the reason is surfaced (when available).

## Accounts and addresses

- **Address**: 20-byte identifier (EOA or contract).
- **EOA (externally owned account)**: wallet controlled by a private key. Can sign transactions.
- **Contract address**: account with code and storage. Cannot sign; it executes when called.
- **`address(0)`**: the zero address. In ERC-20, transfers to `address(0)` are used as burn semantics.

## Solidity basics

- `mapping(K => V)`: key/value storage (like a dictionary). Example: balances per address.
- `struct`: custom record type grouping fields.
- `storage`: persistent on-chain state.
- `memory`: temporary data during execution.

## Visibility and mutability

- `public`: callable from inside and outside.
- `external`: callable from outside (and via `this.`).
- `internal`: callable only inside the contract and derived contracts.
- `private`: callable only inside the same contract.
- `view`: reads state but does not write.
- `pure`: neither reads nor writes state.

## Modifiers and the `_;` placeholder

- Modifier: a reusable wrapper around a function used for access control and checks.
- `_;`: used inside a modifier to indicate "run the function body here".

Example:

```solidity
modifier onlyOwner() {
    require(msg.sender == owner(), "Not owner");
    _; // execute the function body after the checks
}

function mint(address to, uint256 amount) external onlyOwner {
    // this code runs where `_ ;` is placed in the modifier
}
```

## Common runtime values

- `msg.sender`: immediate caller of the function (EOA or contract).
- `msg.value`: ETH attached to the call (only relevant for `payable`).

## ERC-20 terms

- `decimals`: display precision for wallets/UIs. On-chain balances are integers in smallest units.
- Allowance: permission for a spender to use `transferFrom` from an owner account.
- Events: logs emitted by contracts (e.g. ERC-20 `Transfer`, `Approval`) visible on explorers.
