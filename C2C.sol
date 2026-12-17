// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;


contract Calculator {
    function hello() public pure returns(string memory) {
        return "This the contrct B";
    }
}


contract A {
    Calculator Cal = new Calculator();
    function call() public view returns (string memory) {
       return  Cal.hello();
    }
}
