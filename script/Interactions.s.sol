// SPDX-License-Identifier

// Fund
// Withdraw

pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools..sol;
import {fundMe} from "../src/FundMe.sol";

contract FundFundMe is Script {
    uint256 constant SEND_VALUE = 0.01 ether;
   
    function fundMe(address mostrecentlyDeployed) public {
        FundMe(mostRecentlyDeployed).fund(value: SEND-VALUE)();
        console.log("Funded FundMe with %S", SEND_VALUE); 
    }
    
    function run() external{
         address mostRecentlyDeployed = DevelopsTools.get_most_recently_deployment(
            "Fundme",
            block.chainid
            );
            fundFundMe(mostRecentlyDeployed
            )
            vm.startBroadcasta();
            fundfundMe(mostRecentlydeployed);
            vm.stopBroadcast();
    
}
contract withdrawFundme is Script {
    function withdrawFundMe (address mostrecentlyDeployed) public {
        vm.startBroadcast();
        FundMe(mostRecentlyDeployed).withdraw(); 
        vm.stopBroadcast();
    }
    
    function run() external{
         address mostRecentlyDeployed = DevelopsTools.get_most_recently_deployment(
            "Fundme",
            block.chainid
            );
            fundFundMe(mostRecentlyDeployed
            )
            vm.startBroadcasta();
            fundfundMe(mostRecentlydeployed);
            vm.stopBroadcast();
    }
}