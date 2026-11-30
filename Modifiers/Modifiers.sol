
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ModifiersExample {

    address public owner;
    uint public number;

    // Assign the deployer's address as the owner.
    constructor() {
        owner = msg.sender;
    }

    // Modifier that checks whether the caller is the owner.
    modifier onlyOwner() {

        require(msg.sender == owner, "Caller is not the owner");

        // The function body executes at this point.
        _;
    }

    // Modifier that checks whether a number is positive.
    modifier validNumber(uint _number) {

        require(_number > 0, "Number must be greater than zero");

        _;
    }

    // Only the owner can update the number.
    function updateNumber(uint _number)
        public
        onlyOwner
        validNumber(_number)
    {
        number = _number;
    }

    // Only the owner can change ownership.
    function transferOwnership(address _newOwner)
        public
        onlyOwner
    {
        require(_newOwner != address(0), "Invalid new owner");

        owner = _newOwner;
    }
}
