//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract Bank {
    mapping(address => uint256) private balanceOf;

    function deposit(uint256 amount) public payable {
        require(msg.value == amount);

        balanceOf[msg.sender] += amount;
    }

    function withdraw(uint256 amount) public {
        require(amount <= balanceOf[msg.sender], "Insufficient balance");

        balanceOf[msg.sender] -= amount;
        
        (bool sent, ) = msg.sender.call{ value: amount }("");

        require(sent);
        
    }
}