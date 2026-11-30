
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MappingExample {

    // Maps wallet addresses to their balances.
    mapping(address => uint) public balances;

    // Maps wallet addresses to registration status.
    mapping(address => bool) public isRegistered;

    // Store a balance for the caller.
    function setBalance(uint _amount) public {
        balances[msg.sender] = _amount;
    }

    // Retrieve the balance of any address.
    function getBalance(address _user) public view returns (uint) {
        return balances[_user];
    }

    // Register the caller.
    function register() public {
        isRegistered[msg.sender] = true;
    }

    // Check whether an address is registered.
    function checkRegistration(address _user)
        public
        view
        returns (bool)
    {
        return isRegistered[_user];
    }

    // Reset the caller's balance.
    function resetBalance() public {
        delete balances[msg.sender];
    }
}
