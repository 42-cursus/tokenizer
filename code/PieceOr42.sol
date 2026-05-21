// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.6.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

/// @title PieceOr42 - capped ERC20 "gold" token with per-wallet cap and burn support.
contract PieceOr42 is ERC20, ERC20Burnable, Ownable {
    /// @notice Maximum total supply that can ever exist (in smallest units).
    uint256 public maxSupply;

    /// @notice Maximum balance a single wallet is allowed to hold (in smallest units).
    uint256 public maxSupplyPerWallet;

    constructor(
        address recipient,
        address initialOwner
    ) ERC20("PieceOr42", "PO42") Ownable(initialOwner) {
        // Use 4 decimals to mimic "gold pieces" with 1/10000 granularity.
        uint256 decimalMultiplier = 10 ** decimals();

        maxSupply = 1000 * decimalMultiplier; // 1000.0000 PO42
        maxSupplyPerWallet = 100 * decimalMultiplier; // 100.0000 PO42
        _mint(recipient, 42 * decimalMultiplier); // initial 42.0000 PO42
    }

    /// @notice Override decimals to 4 to get 1/10000 smallest units.
    function decimals() public view virtual override returns (uint8) {
        return 4;
    }

    /// @notice Mint new tokens, restricted to the contract owner (multisig).
    /// @dev Global cap (maxSupply) is enforced here; per-wallet cap is enforced in `_update`.
    function mint(address to, uint256 amount) public onlyOwner {
        require(
            totalSupply() + amount <= maxSupply,
            "There is already plenty of gold in circulation, you can't mint that much more"
        );
        _mint(to, amount);
    }

    /// @dev Hook called on every mint, transfer, and burn.
    /// Enforces the per-wallet cap on the recipient after state updates.
    function _update(
        address from,
        address to,
        uint256 amount
    ) internal virtual override {
        // Perform normal ERC20 state changes first.
        super._update(from, to, amount);

        // Burns: to == address(0) -> skip cap check.
        if (to == address(0)) {
            return;
        }

        uint256 newBalance = balanceOf(to);

        if (from == address(0)) {
            // Mint: recipient cannot exceed maxSupplyPerWallet.
            require(
                newBalance <= maxSupplyPerWallet,
                "You are already too rich, you can't hold that much more gold"
            );
        } else {
            // Transfer / transferFrom: recipient cannot exceed maxSupplyPerWallet.
            require(
                newBalance <= maxSupplyPerWallet,
                "That user is already too rich, share your gold with someone else"
            );
        }
    }
}
