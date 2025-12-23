// SPDX-License-Identifier: MIT

pragma solidity 0.7.0;

contract ExampleAssert{

    mapping(address => uint8) public balanceReceived;
    
    function recieveMoney() public payable {
        assert(msg.value == uint8(msg.value));
        balanceReceived[msg.sender] += uint8(msg.value);
    }

    function withdrawMoney(address payable _to,uint8 _amount)public{
        //if(_amount <= balanceReceived[msg.sender]){}
        require(_amount <= balanceReceived[msg.sender],"Not enough funds!");

        balanceReceived[msg.sender] -= _amount;
        _to.transfer(_amount);
        
    }

}