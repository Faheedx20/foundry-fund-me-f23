// SPDX0-License-Identifier: MIT 

pragma solidity ^0.8.18;

import {script} from "forge-std/script.sol";
import {FundMe} from "../src/FundMe.sol";
import {Helperconfig} from "./HelperConfig.s.sol";

contract DeployFundMe is script {
    function run() external return (FundMe) {

        HelperConfig helperConfig = new  HelperConfig(); 
        address ethUsdpricefeeed = helperConfig.activenetwork();

        vm.startBroadcast();
        FundMe fundMe = new FundMe();
        vm.stopBroadcast();
        return FundMe;   
    }
}