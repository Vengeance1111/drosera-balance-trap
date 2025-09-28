// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleBalanceTrap {
    uint256 public constant BALANCE_THRESHOLD = 1000;
    uint256 public triggerCount = 0;
    
    event TrapTriggered(uint256 balance, uint256 threshold, uint256 count);
    
    function checkBalance(uint256[] memory balances) public returns (bool) {
        if (balances.length == 0) return false;
        
        uint256 currentBalance = balances[balances.length - 1];
        
        if (currentBalance < BALANCE_THRESHOLD) {
            triggerCount++;
            emit TrapTriggered(currentBalance, BALANCE_THRESHOLD, triggerCount);
            return true;
        }
        
        return false;
    }
    
    function getTrapInfo() public view returns (uint256, uint256) {
        return (BALANCE_THRESHOLD, triggerCount);
    }
}
