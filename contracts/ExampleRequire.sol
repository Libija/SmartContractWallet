// SPDX-License-Identifier: MIT

pragma solidity 0.7.0;

contract ExampleRequire{

    mapping(address => uint) public balanceReceived;

    function recieveMoney() public payable {
        balanceReceived[msg.sender] += msg.value;
    }

    function withdrawMoney(address payable _to,uint _amount)public{
        //if(_amount <= balanceReceived[msg.sender]){}
        require(_amount <= balanceReceived[msg.sender],"Not enough funds!");

        balanceReceived[msg.sender] -= _amount;
        _to.transfer(_amount);
        
    }

}