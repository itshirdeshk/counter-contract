// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Counter {
    uint256 private count;

    event CountChanged(address indexed user, uint256 newCount);

    // Increment count by 1
    function increment() public {
        count += 1;
        emit CountChanged(msg.sender, count);
    }

    // Decrement count by 1
    function decrement() public {
        require(count > 0, "Count cannot go below zero");
        count -= 1;
        emit CountChanged(msg.sender, count);
    }

    function incrementBy(uint256 value) public {
        require(value > 0, "Value must be greater than zero");
        count += value;
        emit CountChanged(msg.sender, count);
    }

    function decrementBy(uint256 value) public {
        require(count >= value, "Count cannot go below zero");
        count -= value;
        emit CountChanged(msg.sender, count);
    }

    function reset() public {
        count = 0;
        emit CountChanged(msg.sender, count);
    }

    // Read current count
    function getCount() public view returns (uint256) {
        return count;
    }
}
