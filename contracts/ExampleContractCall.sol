// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

contract ContractOne{

    mapping(address => uint) public addressBalances;

    function deposit() public payable{
        addressBalances[msg.sender] += msg.value;
    }

    receive() external payable {
        deposit();
     }

}

contract ContractTwo{
    receive() external payable { }

    function depositOnContractOne(address _contractOne) public{
        //ako znamo ime f-je
        //bytes memory payload = abi.encodeWithSignature("deposit()");
        //(bool success,)=_contractOne.call{value: 10,gas:100000}(payload);
        //require(success);
        
        //Ako znamo tacno contract
        //ContractOne one = ContractOne(_contractOne);
        //one.deposit{value: 10,gas:100000}();

        //ako ne znamo ni ime f-je,saljemo na receive ili fallback
        (bool success,)=_contractOne.call{value: 10,gas:100000}("");
        require(success);
    }
}