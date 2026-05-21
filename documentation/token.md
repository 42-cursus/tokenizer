# ERC‑20 tokens and PieceOr42

## 1. What is a fungible token?

- A fungible token = identical units that can be swapped 1:1 (like coins or in‑game gold).
- On an EVM chain, a token is just:
  - One smart contract address
  - A mapping `balances[address]` inside that contract
- Sending tokens = calling a function on the token contract that updates this internal balance mapping.

---

## 2. ERC‑20: the standard interface

An ERC‑20 token exposes a fixed set of functions so wallets/DEXs can talk to it in a generic way:

- **Read** (non‑state‑changing: blue in Remix)
  - `name()` – token name
  - `symbol()` – ticker
  - `decimals()` – how many decimal places to display
  - `totalSupply()` – total tokens that currently exist
  - `balanceOf(address)` – balance of any address
  - `allowance(owner, spender)` – how much `spender` is allowed to pull from `owner`

- **Write** (state‑changing: orange in Remix)
  - `transfer(to, amount)` – move tokens from the caller to `to`
  - `approve(spender, amount)` – give `spender` permission to use `amount`
  - `transferFrom(from, to, amount)` – move tokens using an existing allowance

Conceptually:

- `transfer` = “I send my own tokens.”
- `approve` + `transferFrom` = “I give a contract permission, and it pulls my tokens later.”

OpenZeppelin’s `ERC20` contract already implements this standard.

---

## 3. PieceOr42: our ERC‑20 configuration

PieceOr42 inherits OpenZeppelin’s ERC20 + ERC20Burnable + Ownable and then adds rules:

- **Metadata**
  - `name = "PieceOr42"`
  - `symbol = "PO42"`
  - `decimals = 4` → 1 token = `10^4` smallest units

- **Supply rules**
  - Initial mint in constructor: `42.0000 PO42` to `recipient`
  - `maxSupply = 1000.0000 PO42`
  - `maxSupplyPerWallet = 100.0000 PO42`

- **Roles**
  - `owner()` (later a multisig) can call `mint(to, amount)`
  - Everyone can transfer and burn their own tokens

- **Mint**
  - `mint` checks: `totalSupply() + amount <= maxSupply`
  - Per‑wallet cap is enforced in the transfer hook, not inside `mint` directly

- **Per‑wallet cap**
  - `_update(from, to, amount)` runs on every mint/transfer/transferFrom
  - After updating balances, it checks:
    - If `to == address(0)`: burn → no cap check
    - Else: `balanceOf(to) <= maxSupplyPerWallet`
  - Different revert message for mint vs transfer

- **Burn**
  - `burn(amount)` and `burnFrom(account, amount)` reduce `balanceOf` and `totalSupply`
  - Emits standard `Transfer(account, address(0), amount)` event
