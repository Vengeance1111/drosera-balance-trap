// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import "../src/SimpleBalanceTrap.sol";

contract DeploySimpleTrap is Script {
    function run() external {
        // Get deployer private key from environment
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        string memory rpcUrl = vm.envString("RPC_URL");
        
        // Set up the RPC URL for Hoodi ETH
        vm.createSelectFork(rpcUrl);
        
        vm.startBroadcast(deployerPrivateKey);
        
        // Deploy the trap contract
        SimpleBalanceTrap trap = new SimpleBalanceTrap();
        
        vm.stopBroadcast();
        
        // Log deployment information
        console.log("SimpleBalanceTrap deployed successfully!");
        console.log("Contract address:", address(trap));
        console.log("Balance threshold:", trap.BALANCE_THRESHOLD());
        console.log("Network: Hoodi ETH");
        console.log("Deployer address:", vm.addr(deployerPrivateKey));
        console.log("RPC URL:", rpcUrl);
    }
}
