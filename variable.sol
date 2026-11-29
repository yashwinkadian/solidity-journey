// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Variables {

    uint256 public age = 18;
    string public name = "Developer";
    bool public learningSolidity = true;

    function updateAge(uint256 _age) public {
        age = _age;
    }
}