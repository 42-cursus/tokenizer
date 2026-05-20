// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.6.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract PieceOr42 is ERC20, ERC20Burnable, Ownable {
    uint256 public maxSupply;
    uint256 public maxSupplyPerWallet;

    constructor(
        address recipient,
        address initialOwner
    ) ERC20("PieceOr42", "PO42") Ownable(initialOwner) {
        uint8 dec = decimals();

        maxSupply = 1000 * 10 ** dec;
        maxSupplyPerWallet = 100 * 10 ** dec;
        _mint(recipient, 42 * 10 ** dec);
    }

    // Drop override if compiler is complaining
    function decimals() public view virtual override returns (uint8) {
        return 4;
    }

    function mint(address to, uint256 amount) public onlyOwner {
        require(
            totalSupply() + amount <= maxSupply,
            "There is already plenty of gold in circulation, you can't mint that much more"
        );
        _mint(to, amount); // per-wallet cap will be checked in _update
    }

    // This is the key hook: called on mint, transfer, and burn
    function _update(
        address from,
        address to,
        uint256 amount
    ) internal virtual override {
        // First do the normal ERC20 state updates
        super._update(from, to, amount);

        // Burns: to == address(0) -> skip cap check
        if (to == address(0)) {
            return;
        }

        // After any mint/transfer, enforce per-wallet cap on 'to'
        uint256 newBalance = balanceOf(to);

        if (from == address(0)) {
            // This is a mint
            require(
                newBalance <= maxSupplyPerWallet,
                "You are already too rich, you can't hold that much more gold"
            );
        } else {
            // This is a transfer or transferFrom
            require(
                newBalance <= maxSupplyPerWallet,
                "That user is already too rich, share your gold with someone else"
            );
        }
    }
}
