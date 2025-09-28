// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/SimpleBalanceTrap.sol";

contract SimpleTrapTest is Test {
    SimpleBalanceTrap trap;
    
    function setUp() public {
        trap = new SimpleBalanceTrap();
    }
    
    function testTrapTriggers() public {
        uint256[] memory balances = new uint256[](3);
        balances[0] = 1500;
        balances[1] = 1200;
        balances[2] = 500; // Below threshold
        
        bool shouldTrigger = trap.checkBalance(balances);
        
        assertTrue(shouldTrigger, "Should trigger when balance < 1000");
        
        (uint256 threshold, uint256 count) = trap.getTrapInfo();
        assertEq(count, 1, "Trigger count should be 1");
        assertEq(threshold, 1000, "Threshold should be 1000");
    }
    
    function testTrapDoesNotTrigger() public {
        uint256[] memory balances = new uint256[](2);
        balances[0] = 1500;
        balances[1] = 1200; // Still above threshold
        
        bool shouldTrigger = trap.checkBalance(balances);
        
        assertFalse(shouldTrigger, "Should not trigger when balance >= 1000");
    }
}
