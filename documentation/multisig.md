# Multisig minting and OrdreForgerons42

## 1. What is a multisig?

- A multisig (“multi‑signature”) is a smart contract that requires **several** owners to approve an action before it is executed.
- Instead of one private key controlling a privilege (like minting), you have a group of addresses and a threshold.
- This reduces risk:
  - No single person can abuse the mint.
  - If one key is hacked, the attacker still cannot mint alone.

---

## 2. What OrdreForgerons42 controls

`OrdreForgerons42` is a multisig **controller** for `PieceOr42`:

- It stores:
  - A list of owner addresses (`owners` + `isOwner` mapping).
  - A `requiredConfirmations` threshold (e.g. 2‑of‑3).
  - A reference to the token: `PieceOr42 public token`.
- After deployment, we transfer ownership of `PieceOr42` to the multisig:
  - `PieceOr42.owner()` becomes the address of `OrdreForgerons42`.
  - Only the multisig can call `PieceOr42.mint`.

So: `PieceOr42` defines the mint rules and caps, and `OrdreForgerons42` decides **when** `mint` is allowed to be called.

---

## 3. Mint requests: data and roles

To avoid directly minting on the first click, the multisig uses **mint requests**:

- On‑chain struct:

  ```solidity
  struct MintRequest {
      address to;
      uint256 amount;
      uint256 confirmations;
      bool executed;
      mapping(address => bool) approvedBy;
  }
  ```

- Stored in:
  - `mintRequestCount`: counter used as ID.
  - `mintRequests[requestId]`: mapping from ID to `MintRequest`.

Roles:

- **Owners**
  - Stored in `owners` array and `isOwner` mapping.
  - Only addresses with `isOwner[addr] == true` can:
    - Create a mint request (`submitMint`).
    - Approve a mint request (`approveMint`).

- **Token**
  - `token` is the `PieceOr42` contract.
  - Only this contract (as `owner()`) can call `token.mint`.

---

## 4. Workflow: how a multisig mint happens

High‑level steps:

1. An owner proposes a mint with `submitMint(to, amount)`.
2. The request is saved on‑chain and counts the creator’s approval.
3. Other owners call `approveMint(requestId)`.
4. When `confirmations >= requiredConfirmations`, the multisig calls `PieceOr42.mint`.

Mermaid view:

```mermaid
sequenceDiagram
    participant O1 as Owner 1
    participant O2 as Owner 2
    participant M as OrdreForgerons42
    participant T as PieceOr42

    O1->>M: submitMint(to, amount)
    M->>M: Create MintRequest (confirmations = 1)

    O2->>M: approveMint(requestId)
    M->>M: confirmations++

    alt confirmations >= requiredConfirmations
        M->>T: mint(to, amount)
        T->>T: Update balances and totalSupply
    end
```

This means **no single owner** can directly call `mint`: they must pass through this request/approval flow.

---

## 5. Key functions

### `submitMint(address to, uint256 amount)`

- Restricted by `onlyOwner`.
- Effects:
  - Increments `mintRequestCount` to get a new `requestId`.
  - Creates a `MintRequest` in `mintRequests[requestId]`.
  - Sets:
    - `req.to = to`
    - `req.amount = amount`
    - `req.executed = false`
    - `req.approvedBy[msg.sender] = true`
    - `req.confirmations = 1` (creator auto‑approves)

Result: a pending mint order stored on‑chain.

### `approveMint(uint256 requestId)`

- Restricted by `onlyOwner`.
- Checks:
  - `!req.executed` → cannot approve an already executed request.
  - `!req.approvedBy[msg.sender]` → each owner can approve only once.
- Effects:
  - Marks `req.approvedBy[msg.sender] = true`.
  - Increments `req.confirmations`.
  - If `req.confirmations >= requiredConfirmations`:
    - Sets `req.executed = true`.
    - Calls `token.mint(req.to, req.amount)`.

If the underlying token checks fail (global cap or per‑wallet cap), the mint will revert inside `PieceOr42` and the whole tx reverts, but the **multisig logic still ensures** that only an approved request can even attempt to call `mint`.
