// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {PiggyBank} from "../src/Piggy_bank.sol";

contract PiggyBankTest is Test {
    PiggyBank piggyBank;
    address user = address(1);

    function setUp () public {
        vm.deal(user,5 ether);
        vm.prank(user);
        piggyBank = new PiggyBank();
        
    }
    function testDeposit () public {
        vm.prank(user);
        piggyBank.deposit{value: 1 ether} ();
        assertEq(piggyBank.getBalance(),1 ether);
    }
    function testReceiveFunctionn () public {
        vm.prank(user);
        (bool success,) = payable(piggyBank).call{value: 2 ether}("");
        require(success,"transaction failed");
        assertEq(piggyBank.getBalance(),2 ether);
    }
    function testWithdrawAll () public {
        vm.startPrank(user);
        piggyBank.deposit{value: 2 ether}();
        piggyBank.withdrawAll();
        vm.stopPrank();
        assertEq(piggyBank.getBalance(),0 );
    }
}
