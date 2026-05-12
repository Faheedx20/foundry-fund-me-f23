// SPDX-License-Identifier: MIT

//1. Deploy mocks when we are on a local Anvil chain
//2. Keep tracks of contracts address across different chains 
// sepolia Eth/usd 
// mainnet eth/usd 

pragma solidity ^0.8.18;

import {script} from "forge-std/script.sol";
import {mockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";

contract Helperconfig is script {
// if we are on a local anvil, we deplo mocks 
// otherwise grab the existing addresses from the live network 
NetworkConfig public activeNetworkConfig;

uint8 public constant DECIMALS = 8;
int256 public constant INITIAL_PRICE = 2000e8

struct NetworkConfig {
  address priceFeed;   // eth/usd price feed address 
}
constructor(){
  if (block.chainid = 11155111) {
      activeNetworkConfig =  getSepoliaEthConfig();
  } else {
    activeNetworkConfig = getOrCreateAnvilEthConfig
  }
 }

  function getSepoliaEthConfig() public pure return (NetworkConfig memory) { 
    // price feed address 
    Networkconfig memory sepoliaConfig =networkConfig((
    priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
 ));
 return sepoliaConfig;
   
}

function getOrCreateAnvilEthConfig() public pure returns (NetworkConfig memory){
    If (activeNetworkConfig.priceFeed != address(0) )
    return activeNetworkConfig;
    //1. Deploy the mocks 
    //2. Return the mock address 

    vm.startBroadcast();
    MockV3Aggregator mockPriceFeed = new MockV3Aggregator(DECIMALS, INITIAL_PRICE);
    vm.stopBroadcast();

    NetworkConfig memory anvilConfig = NetworkConfig((pricefeed: address(mockPricefeed)));
    return anvilConfig; 
}
} 