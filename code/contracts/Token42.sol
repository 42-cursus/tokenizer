// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title Token42
 * @dev Simple ERC20 (BEP20 compatible) Token for the 42 Tokenizer project.
 * It includes an initial supply given to the creator, and the ability
 * for the owner to mint more tokens (as an example of privilege/ownership).
 */
contract Token42 is ERC20, Ownable {
    /**
     * @dev Constructor that sets the name and symbol of the token.
     * Mints the initial supply to the deployer.
     * @param initialSupply The initial amount of tokens to mint (in wei).
     */
    constructor(uint256 initialSupply) ERC20("Tokenizer 42", "TK42") Ownable(msg.sender) {
        _mint(msg.sender, initialSupply);
    }

    /**
     * @dev Function to mint new tokens.
     * Only the owner can call this function.
     * @param to The address that will receive the minted tokens.
     * @param amount The amount of tokens to mint.
     */
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
