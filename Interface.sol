// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract A {

    function add(uint a, uint b) virtual public pure returns (uint){
        uint c;
        c = a + b;
        return c;
    }

    function substract(int a , int b) virtual public pure returns (int) {
        return a - b;
    }

    function multiply(uint a, uint b) virtual public pure returns(uint) {
        return a * b;
    }

    function  divide(int a, int b) virtual public pure returns(int) {
        return a / b;
    }

}

contract B is A {

    

}