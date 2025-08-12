// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract SimpleBank {
    mapping(address => uint256) private balances;

    // Deposit ETH into the bank
    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than zero");
        balances[msg.sender] += msg.value;
    }

    // Withdraw ETH from the bank
    function withdraw(uint256 _amount) public {
        require(_amount > 0, "Withdraw amount must be greater than zero");
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        // Update state first to prevent reentrancy
        balances[msg.sender] -= _amount;

        // Transfer ETH to sender
        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success, "Withdraw failed");
    }

    // Get account balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}
