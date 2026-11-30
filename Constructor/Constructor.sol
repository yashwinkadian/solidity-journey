
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConstructorExample {

    string public contractName;
    address public owner;
    uint public deploymentTime;
    uint public initialValue;

    // Constructor executes automatically during deployment.
    constructor(string memory _name, uint _value) {

        // Initialize the contract name.
        contractName = _name;

        // Store the address of the deploying account.
        owner = msg.sender;

        // Store the deployment block timestamp.
        deploymentTime = block.timestamp;

        // Initialize another state variable.
        initialValue = _value;
    }

    // Returns the address of the contract owner.
    function getOwner() public view returns (address) {
        return owner;
    }
}
