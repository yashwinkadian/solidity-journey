
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VisibilityMutability {

    uint public number = 50;

    // PUBLIC: Can be accessed internally and externally.
    function publicFunction() public pure returns (string memory) {
        return "Public function";
    }

    // PRIVATE: Accessible only inside this contract.
    function privateFunction() private pure returns (uint) {
        return 100;
    }

    // INTERNAL: Accessible inside this contract and child contracts.
    function internalFunction() internal pure returns (uint) {
        return 200;
    }

    // EXTERNAL: Designed to be called from outside the contract.
    function externalFunction() external pure returns (string memory) {
        return "External function";
    }

    // VIEW: Reads contract state but does not modify it.
    function readNumber() public view returns (uint) {
        return number;
    }

    // PURE: Does not read or modify contract state.
    function multiply(uint a, uint b) public pure returns (uint) {
        return a * b;
    }

    // Demonstrating internal access to private and internal functions.
    function accessInternalFunctions() public pure returns (uint, uint) {
        return (privateFunction(), internalFunction());
    }

    // This function modifies contract state.
    function updateNumber(uint _number) public {
        number = _number;
    }
}
