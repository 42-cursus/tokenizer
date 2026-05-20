// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {PieceOr42} from "./PieceOr42.sol";

contract MintMultisig42 {
    PieceOr42 public token;

    address[] public owners;
    mapping(address => bool) public isOwner;
    uint256 public requiredConfirmations;

    struct MintRequest {
        address to;
        uint256 amount;
        uint256 confirmations;
        bool executed;
        mapping(address => bool) approvedBy;
    }

    uint256 public mintRequestCount;
    mapping(uint256 => MintRequest) public mintRequests;

    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not multisig owner");
        _;
    }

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

    function submitMint(
        address to,
        uint256 amount
    ) external onlyOwner returns (uint256 requestId) {
        requestId = ++mintRequestCount;
        MintRequest storage req = mintRequests[requestId];
        req.to = to;
        req.amount = amount;
        req.executed = false;
        // creator auto-approves
        req.approvedBy[msg.sender] = true;
        req.confirmations = 1;
    }

    function approveMint(uint256 requestId) external onlyOwner {
        MintRequest storage req = mintRequests[requestId];
        require(!req.executed, "Already executed");
        require(!req.approvedBy[msg.sender], "Already approved");

        req.approvedBy[msg.sender] = true;
        req.confirmations += 1;

        if (req.confirmations >= requiredConfirmations) {
            // Call the token's mint; MintMultisig42 must be the token's owner
            req.executed = true;
            token.mint(req.to, req.amount);
        }
    }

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
