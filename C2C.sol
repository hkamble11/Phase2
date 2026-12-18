
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract first {

    function hello() public pure returns(string memory) {
        return "Hello from main Conatrct";
    }
}


contract second{
  
    first f = new first();
  function get() public view returns (string memory) {
    return  f.hello();
  }
}

contract third {
   second s;
   constructor(address _address) {
        s = second(_address);
   }
    function g() public view returns (string memory) {
        return s.get();
    }
}

