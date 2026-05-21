// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {PieceOr42} from "./PieceOr42.sol";

/// @title OrdreForgerons42 - multisig controller for minting PieceOr42 tokens.
/// @notice Owners must collectively approve mint requests before new tokens are minted.
contract OrdreForgerons42 {
    /// @notice The ERC20 token contract controlled by this multisig (must be the owner of PieceOr42).
    PieceOr42 public token;

    /// @notice List of owner addresses participating in the multisig.
    address[] public owners;

    /// @notice Quick lookup for "is this address an owner?".
    mapping(address => bool) public isOwner;

    /// @notice Number of confirmations required to execute a mint.
    uint256 public requiredConfirmations;

    /// @notice A single mint request that owners can approve.
    struct MintRequest {
        address to;
        uint256 amount;
        uint256 confirmations;
        bool executed;
        mapping(address => bool) approvedBy;
    }

    /// @notice Number of mint requests created so far (used as ID).
    uint256 public mintRequestCount;

    /// @notice Mapping of request ID to MintRequest data.
    mapping(uint256 => MintRequest) public mintRequests;

    /// @dev Restricts a function to multisig owners only.
    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not multisig owner");
        _;
    }

    /// @param _owners List of owner addresses.
    /// @param _requiredConfirmations Number of approvals needed to execute a mint.
    /// @param _token The PieceOr42 token to control (must later set this multisig as its owner).
    constructor(
        address[] memory _owners,
        uint256 _requiredConfirmations,
        PieceOr42 _token
    ) {
        require(_owners.length > 0, "Owners required");
        require(
            _requiredConfirmations > 0 &&
                _requiredConfirmations <= _owners.length,
            "Invalid confirmations"
        );

        for (uint256 i = 0; i < _owners.length; i++) {
            address owner = _owners[i];
            require(owner != address(0), "Zero owner");
            require(!isOwner[owner], "Owner not unique");
            isOwner[owner] = true;
            owners.push(owner);
        }

        requiredConfirmations = _requiredConfirmations;
        token = _token;
    }

    /// @notice Create a new mint request for `amount` tokens to `to`.
    /// @dev The caller auto-approves the request once when it is created.
    function requestMint(
        address to,
        uint256 amount
    ) external onlyOwner returns (uint256 requestId) {
        requestId = ++mintRequestCount;
        MintRequest storage req = mintRequests[requestId];
        req.to = to;
        req.amount = amount;
        req.executed = false;
        // The creator's approval is counted in the initial confirmations, so we set it to true and start confirmations at 1.
        req.approvedBy[msg.sender] = true;
        req.confirmations = 1;
    }

    /// @notice Approve an existing mint request; if enough approvals, execute the mint.
    /// @dev Once confirmations >= requiredConfirmations, this contract calls PieceOr42.mint.
    function approveMint(uint256 requestId) external onlyOwner {
        MintRequest storage req = mintRequests[requestId];
        require(
            !req.executed,
            "The order has already been approved and executed"
        );
        require(
            !req.approvedBy[msg.sender],
            "You have already approved this order, are you losing your memory?"
        );

        req.approvedBy[msg.sender] = true;
        req.confirmations += 1;

        if (req.confirmations >= requiredConfirmations) {
            req.executed = true;
            // OrdreForgerons42 must be the owner() of PieceOr42 for this call to succeed.
            token.mint(req.to, req.amount);
        }
    }

    /// @notice Return basic information about a mint request (without the per-owner approvals mapping).
    function getMintRequest(
        uint256 requestId
    )
        external
        view
        returns (
            address to,
            uint256 amount,
            uint256 confirmations,
            bool executed
        )
    {
        MintRequest storage req = mintRequests[requestId];
        return (req.to, req.amount, req.confirmations, req.executed);
    }
}
