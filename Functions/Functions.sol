
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Demonstrating different types of functions in Solidity.
contract Functions {

    uint public number = 10;

    // 1. Function with no parameters.
    // It updates the state variable.
    function setDefaultNumber() public {
        number = 100;
    }

    // 2. Function with a parameter.
    // The supplied value is stored in the state variable.
    function setNumber(uint _number) public {
        number = _number;
    }

    // 3. Function that returns a value.
    function getNumber() public view returns (uint) {
        return number;
    }

    // 4. Function with multiple parameters.
    // It adds two numbers and returns the result.
    function addNumbers(uint a, uint b)
        public
        pure
        returns (uint)
    {
        return a + b;
    }

    // 5. Function with multiple return values.
    function calculate(uint a, uint b)
        public
        pure
        returns (uint sum, uint product)
    {
        sum = a + b;
        product = a * b;
    }
}
