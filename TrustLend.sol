// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TrustLend {

    mapping(address => uint256) public deposits;

    event Deposited(address indexed user, uint256 amount);

    function deposit() external payable {
        require(msg.value > 0, "Amount required");
        deposits[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    function getDeposit(address user)
        external
        view
        returns(uint256)
    {
        return deposits[user];
    }
}
