//SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import "forge-std/Test.sol";
import "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage public simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    function testSet(uint256 value) public {
        uint256 value = bound(value, 0, type(uint256).max);
        simpleStorage.set(value);
        assertEq(value, simpleStorage.get(), "The stored value should match the set value");
    }

    function testGet() public {
        uint256 value = 100;
        simpleStorage.set(value);
        uint256 retrievedValue = simpleStorage.get();
        assertEq(retrievedValue, value, "The retrieved value should match the set value");
    }
     
}

