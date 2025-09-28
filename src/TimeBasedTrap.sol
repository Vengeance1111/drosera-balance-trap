// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TimeBasedTrap {
    uint256 public constant BALANCE_THRESHOLD = 1000;
    uint256 public constant TIME_WINDOW = 10; // 10 blocks
    uint256 public triggerCount = 0;
    
    event RapidWithdrawalDetected(uint256 withdrawalCount, uint256 timeWindow, uint256 totalTriggers);
    
    struct BalanceRecord {
        uint256 blockNumber;
        uint256 balance;
    }
    
    // Detect rapid withdrawals within a time window
    function detectRapidWithdrawals(BalanceRecord[] memory records) public returns (bool) {
        if (records.length < 2) return false;
        
        uint256 withdrawalCount = 0;
        uint256 currentBlock = records[records.length - 1].blockNumber;
        uint256 windowStart = currentBlock > TIME_WINDOW ? currentBlock - TIME_WINDOW : 0;
        
        // Count withdrawals within the time window
        for (uint i = 1; i < records.length; i++) {
            if (records[i].blockNumber >= windowStart) {
                if (records[i].balance < records[i-1].balance) {
                    withdrawalCount++;
                }
            }
        }
        
        // Trigger if 3+ withdrawals in the time window
        if (withdrawalCount >= 3) {
            triggerCount++;
            emit RapidWithdrawalDetected(withdrawalCount, TIME_WINDOW, triggerCount);
            return true;
        }
        
        return false;
    }
    
    function getTrapStats() public view returns (uint256, uint256, uint256) {
        return (BALANCE_THRESHOLD, TIME_WINDOW, triggerCount);
    }
    
    // Helper function for testing
    function simulateTestData() public view returns (BalanceRecord[] memory) {
        BalanceRecord[] memory records = new BalanceRecord[](5);
        records[0] = BalanceRecord(block.number - 15, 2000);
        records[1] = BalanceRecord(block.number - 12, 1800);
        records[2] = BalanceRecord(block.number - 8, 1500);
        records[3] = BalanceRecord(block.number - 5, 1200);
        records[4] = BalanceRecord(block.number - 1, 1000);
        return records;
    }
}
