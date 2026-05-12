// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {fundMe} from "../../src/fundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";

contract FundMeTest is Test {
    FundMe fundMe;

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether; // 10000000000000000000000
    uint256 constant STARTING_BALANCE = 10 ether;
    uint constant GAS_PRICE = 1;
    
    function setUp() external {
        // fundMe = new FundMe(0X226223773733828838384347347373
        DeployfundMe deployfundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER, STARTING_BALANCE);
    }
    
        function testMinimumDollarIsFive() public {
            assertEq(fundMe.MINIMUM_USD(), 5e18);
        }
}














function 