
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StructsArrays {

    // Creating a custom data type using struct.
    struct Student {
        string name;
        uint age;
        bool isRegistered;
    }

    // Dynamic array storing multiple Student records.
    Student[] public students;

    // Fixed-size array containing five numbers.
    uint[5] public numbers;

    // Add a student to the dynamic array.
    function addStudent(string memory _name, uint _age) public {

        Student memory newStudent = Student({
            name: _name,
            age: _age,
            isRegistered: true
        });

        // Add the new student to the array.
        students.push(newStudent);
    }

    // Return the total number of students.
    function getStudentCount() public view returns (uint) {
        return students.length;
    }

    // Update an element in the fixed-size array.
    function updateNumber(uint _index, uint _value) public {
        require(_index < numbers.length, "Invalid index");

        numbers[_index] = _value;
    }

    // Remove the last student from the array.
    function removeLastStudent() public {
        require(students.length > 0, "No students available");

        students.pop();
    }

    // Return the details of a student at a particular index.
    function getStudent(uint _index)
        public
        view
        returns (string memory, uint, bool)
    {
        require(_index < students.length, "Invalid index");

        Student memory selectedStudent = students[_index];

        return (
            selectedStudent.name,
            selectedStudent.age,
            selectedStudent.isRegistered
        );
    }
}
