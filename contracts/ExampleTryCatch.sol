// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0; 

contract ExampleTryCatch{
    error NotAllowed(string);
    function aFunction() public pure{
        require(false,"Error message");
        //assert(false);
        //revert NotAllowed("You are not allowed");
    }


}

contract ErrorHandling{
     event ErrorLogging(string reason);
     event ErrorLogCode(uint code);
     event ErrorLogBytes(bytes lowLevelData);
    
    function catchTheError() public{
       
        ExampleTryCatch will = new ExampleTryCatch();
        
        try will.aFunction(){
            //Ovdje ide kod ako radi
        }catch Error(string memory reason){
            emit ErrorLogging(reason);
        }catch Panic(uint errorCode){
            emit ErrorLogCode(errorCode);
        }catch(bytes memory lowLevelData){
            emit ErrorLogBytes(lowLevelData);

        }
    }

}