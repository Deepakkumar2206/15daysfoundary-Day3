// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "forge-std/Test.sol";
import "../src/SimpleBank.sol";

contract SimpleBankTest is Test {
    SimpleBank bank;

    function setUp() public {
        bank = new SimpleBank();
    }

    function testDeposit() public {
        bank.deposit{value: 1 ether}();
        assertEq(bank.getBalance(), 1 ether);
    }

    function testWithdraw() public {
        // First deposit 1 ether
        bank.deposit{value: 1 ether}();
        assertEq(bank.getBalance(), 1 ether);

        // Withdraw 0.5 ether
        bank.withdraw(0.5 ether);
        assertEq(bank.getBalance(), 0.5 ether);
    }

    function testGetBalance() public {
        bank.deposit{value: 2 ether}();
        assertEq(bank.getBalance(), 2 ether);
    }

    // Let this contract receive ETH from bank.withdraw
    receive() external payable {}
}
