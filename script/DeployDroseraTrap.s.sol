// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import "../src/DroseraBalanceTrap.sol";

contract DeployDroseraTrap is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        string memory rpcUrl = vm.envString("RPC_URL");
        
        vm.createSelectFork(rpcUrl);
        vm.startBroadcast(deployerPrivateKey);
        
        DroseraBalanceTrap trap = new DroseraBalanceTrap();
        
        vm.stopBroadcast();
        
        console.log("DroseraBalanceTrap deployed successfully!");
        console.log("Contract address:", address(trap));
        console.log("Target wallet:", trap.TARGET_WALLET());
        console.log("Balance threshold:", trap.BALANCE_THRESHOLD());
        console.log("Network: Hoodi ETH");
        console.log("Deployer address:", vm.addr(deployerPrivateKey));
    }
}
