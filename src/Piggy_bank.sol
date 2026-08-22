// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PiggyBank {
    address public owner ;
    constructor () {
        owner = msg.sender;
    }
    event Deposit (address indexed sender,uint256 amount);
    event withdraw (address indexed recevier,uint256 amount);

    // ETH sent without calldata
    receive () external payable{
        emit Deposit (msg.sender,msg.value);
    }
    // If unknown function is called or ETH sent with calldata
    fallback () external payable {
        emit Deposit (msg.sender,msg.value);
    }
    // deposit 
    function deposit () external payable  {
        require(msg.value > 0,"Send ETH");
        emit Deposit (msg.sender,msg.value);
    }
    // remove all eth 
    function withdrawAll () public {
        require(owner==msg.sender,"Not owner");
        uint256 amount = address(this).balance;
        (bool success,) = payable(owner).call{value: amount}("");
        require(success, "transfer failed");
        emit withdraw(owner, amount);
    }
    // check balance
    function getBalance () public view returns (uint256){
        return address(this).balance;
    }
}
