// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/DroseraBalanceTrap.sol";

contract DroseraBalanceTrapTest is Test {
    DroseraBalanceTrap trap;
    
    function setUp() public {
        trap = new DroseraBalanceTrap();
    }
    
    function testCollectFunction() public {
        bytes memory collectedData = trap.collect();
        (address wallet, uint256 balance, uint256 blockNum) = abi.decode(collectedData, (address, uint256, uint256));
        assertEq(wallet, trap.TARGET_WALLET(), "Should collect target wallet");
        assertTrue(blockNum > 0, "Should have block number");
    }
    
    function testShouldRespondTriggers() public {
        bytes[] memory data = new bytes[](2);
        uint256 currentBlock = block.number;
        
        // Use safe block numbers (avoid underflow)
        data[0] = abi.encode(trap.TARGET_WALLET(), 1500, currentBlock > 10 ? currentBlock - 10 : 1);
        data[1] = abi.encode(trap.TARGET_WALLET(), 500, currentBlock > 1 ? currentBlock - 1 : 1);
        
        (bool shouldTrigger, bytes memory responseData) = trap.shouldRespond(data);
        assertTrue(shouldTrigger, "Should trigger when balance < threshold");
        
        // Use responseData to avoid warning
        assertGt(responseData.length, 0, "Response data should not be empty");
    }
    
    function testShouldRespondNoTrigger() public {
        bytes[] memory data = new bytes[](1);
        data[0] = abi.encode(trap.TARGET_WALLET(), 1500, block.number);
        
        (bool shouldTrigger, bytes memory responseData) = trap.shouldRespond(data);
        assertFalse(shouldTrigger, "Should not trigger when balance >= threshold");
        assertEq(responseData.length, 0, "Response data should be empty when no trigger");
    }
}
