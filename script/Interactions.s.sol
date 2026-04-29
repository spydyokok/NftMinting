// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;




import {Script} from "forge-std/Script.sol";
import {Nft} from "../src/Nft.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract Interaction is Script {

    string public constant min = "ipfs://QmZEnHBKky7agRqZPy3Y4FJBXF3scQMbgARxoNPqMsK41B";

    function run() external {
        address MostRecentlyDeployedContract = DevOpsTools.get_most_recent_deployment("Nft", block.chainid);
      mintNftWith(MostRecentlyDeployedContract);
    }
  

    function mintNftWith(address MostrecentlyDeployedContract) public {
        vm.startBroadcast();
        Nft(MostrecentlyDeployedContract).mint(min);
        vm.stopBroadcast();
    }
}

