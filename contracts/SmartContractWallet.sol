// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0; 

contract SmartContractWallet{
    address payable owner;

    mapping(address => uint) public allowance;
    mapping(address => bool) public isAllowedToSend;

    mapping(address => bool) public guardians;
    address payable nextOwner;
    mapping(address => mapping(address => bool)) nextOwnerGuardianVotedBool;
    uint guardiansResetCount;
    uint public constant confirmationsFromGuardiansForReset = 3;

    constructor(){
        owner = payable(msg.sender);
    }

    function setAllowance(address _for,uint _amount) public{
        require(msg.sender == owner,"You are not the owner!");
        allowance[_for] = _amount;

        if(_amount > 0){
            isAllowedToSend[_for] = true;
        }else{
            isAllowedToSend[_for] = false;
        }
    }

    function setGuardian(address _guardian,bool _isGuardian) public {
        require(msg.sender == owner,"You are not the owner!");
        guardians[_guardian] = _isGuardian;
    }

    receive() external payable{}

    function transfer(address payable _to,uint _amount,bytes memory _payload) public returns(bytes memory){
        //require(msg.sender == owner,"You are not the owner!");
        if(msg.sender != owner){
            require(allowance[msg.sender] >= _amount,"You are trying to send more then you are allowed to!");
            require(isAllowedToSend[msg.sender],"You are not allowed to send");

            allowance[msg.sender] -= _amount;
        }

        (bool success,bytes memory returnData) = _to.call{value:_amount}(_payload);
        require(success,"Call was not successful");
        return returnData;
    }

    function proposeNewOwner(address payable _newOwner) public{
        require(guardians[msg.sender],"You are not the guardian!");
        require(nextOwnerGuardianVotedBool[_newOwner][msg.sender] == false,"You already voted!");
        if(_newOwner != nextOwner){
            nextOwner = _newOwner;
            guardiansResetCount = 0;
        }

        guardiansResetCount++;
        nextOwnerGuardianVotedBool[_newOwner][msg.sender] == true;

        if(guardiansResetCount >= confirmationsFromGuardiansForReset){
            owner = nextOwner;
            nextOwner = payable(address(0));
        }
    }

}