// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/TimeBasedTrap.sol";

contract TimeBasedTrapTest is Test {
    TimeBasedTrap trap;
    
    function setUp() public {
        trap = new TimeBasedTrap();
    }
    
    function testRapidWithdrawals() public {
        TimeBasedTrap.BalanceRecord[] memory records = new TimeBasedTrap.BalanceRecord[](5);
        uint256 currentBlock = block.number;
        
        // Simulate rapid withdrawals in last 10 blocks
        records[0] = TimeBasedTrap.BalanceRecord(currentBlock - 15, 2000);
        records[1] = TimeBasedTrap.BalanceRecord(currentBlock - 12, 1800); // withdrawal
        records[2] = TimeBasedTrap.BalanceRecord(currentBlock - 8, 1500);  // withdrawal  
        records[3] = TimeBasedTrap.BalanceRecord(currentBlock - 5, 1200);  // withdrawal
        records[4] = TimeBasedTrap.BalanceRecord(currentBlock - 1, 1000);  // 3 withdrawals in last 10 blocks
        
        bool detected = trap.detectRapidWithdrawals(records);
        
        assertTrue(detected, "Should detect 3+ withdrawals in time window");
    }
    
    function testNormalActivity() public {
        TimeBasedTrap.BalanceRecord[] memory records = new TimeBasedTrap.BalanceRecord[](3);
        uint256 currentBlock = block.number;
        
        records[0] = TimeBasedTrap.BalanceRecord(currentBlock - 25, 2000);
        records[1] = TimeBasedTrap.BalanceRecord(currentBlock - 20, 1900); // 1 withdrawal (outside window)
        records[2] = TimeBasedTrap.BalanceRecord(currentBlock - 15, 1800); // 1 withdrawal (outside window)
        
        bool detected = trap.detectRapidWithdrawals(records);
        
        assertFalse(detected, "Should not trigger for normal activity");
    }
    
    function testHelperFunction() public {
        TimeBasedTrap.BalanceRecord[] memory records = trap.simulateTestData();
        assertEq(records.length, 5, "Should return test data");
    }
}
