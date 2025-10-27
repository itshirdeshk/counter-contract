// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

contract CounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
    }

    function testInitialCountIsZero() public view {
        uint256 count = counter.getCount();
        assertEq(count, 0, "Initial count should be 0");
    }

    function testIncrement() public {
        counter.increment();
        uint256 count = counter.getCount();
        assertEq(count, 1, "Count should increment to 1");
    }

    function testDecrement() public {
        counter.increment();
        counter.decrement();
        uint256 count = counter.getCount();
        assertEq(count, 0, "Count should return to 0 after increment and decrement");
    }

    function test_RevertWhenDecrementBelowZero() public {
        vm.expectRevert();
        counter.decrement();
    }
}
