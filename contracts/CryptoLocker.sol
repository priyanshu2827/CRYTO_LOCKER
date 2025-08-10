// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CryptoLocker {
    struct Deposit {
        uint256 amount;
        uint256 unlockTime;
    }

    mapping(address => Deposit) public deposits;

    function deposit(uint256 lockTimeInSeconds) external payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        require(deposits[msg.sender].amount == 0, "Existing deposit found");

        deposits[msg.sender] = Deposit({
            amount: msg.value,
            unlockTime: block.timestamp + lockTimeInSeconds
        });
    }

    function withdraw() external {
        Deposit memory userDeposit = deposits[msg.sender];
        require(userDeposit.amount > 0, "No deposit found");
        require(block.timestamp >= userDeposit.unlockTime, "Lock time not expired");

        uint256 amount = userDeposit.amount;
        deposits[msg.sender].amount = 0;

        (bool sent, ) = payable(msg.sender).call{value: amount}("");
        require(sent, "Failed to send Ether");
    }

    function getRemainingTime(address user) external view returns (uint256) {
        if (block.timestamp >= deposits[user].unlockTime) {
            return 0;
        } else {
            return deposits[user].unlockTime - block.timestamp;
        }
    }
}
