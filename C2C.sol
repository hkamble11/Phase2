
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract first {

    function hello() public pure returns(string memory) {
        return "Hello from main Conatrct";
    }
    function secret() private  pure returns (string memory) {
        return "Secret";
    }

    function inside() internal  pure returns (string memory) {
        return "Visibility Internal";
    }

    function outside() external  pure returns (string memory) {
        return "Visibility External";
    }
}

contract second{
    first f = new first();

  function get() public view returns (string memory) {
    return  f.outside();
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

