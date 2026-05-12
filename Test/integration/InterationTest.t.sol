// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {fundMe} from "../../src/fundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe, withdrawalfundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
     FundMe fundMe;

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether; // 10000000000000000000000
    uint256 constant STARTING_BALANCE = 10 ether;
    uint constant GAS_PRICE = 1;

        function setup() external{
        DeployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER, STARTING_BALANCE);
    }
    
    function testUserCanFundInteractions() public{
        FundFundMe fundfundMe = new FundFundMe();
        fundFundMe.fundFundMe(address(fundMe));

        withdrawFundMe withdrawfundMe = new withdrawfundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        assert(address(fundMe).balance == 0);
    }
}  