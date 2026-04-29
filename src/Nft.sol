// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";



contract Nft is ERC721{

error Nft__alreadyImported();
error Nft__mintingstopped();


  enum Appr {
    NOT_ALLOWED,
    ALLOWED
}

enum Time {
    PAUSED
}

   address private  immutable owner;
   uint256 private s_tokenCounter;
   Appr private s_apprState;
   Time private s_time;
   uint256 time;

   mapping(uint256 => string) private s_tokenToUri;
   mapping(address => Appr) private s_whocanmint;
 

   modifier onlyOwner() {
    require(msg.sender == owner, "not owner");
    _;
   }

   modifier onlyApprovals() {
    require(msg.sender == owner, "not owner");
    _;
   }

    constructor() ERC721("NFT","NT") {
        s_tokenCounter = 0;
        owner = msg.sender;
        time = block.timestamp + 3 minutes;
        
    }


function ownerApproval(address from) public onlyOwner {
    s_whocanmint[from] = Appr.ALLOWED;
}



function mint(string memory tokenUri) public payable  {
    s_tokenToUri[s_tokenCounter] = tokenUri;

    if(balanceOf(msg.sender) == 1){
        revert Nft__alreadyImported();
    } else {
    require(msg.value >= 0.00000001 ether);
    require(s_whocanmint[msg.sender] == Appr.ALLOWED || msg.sender == owner, "not allowed by owner" );
    _safeMint(msg.sender, s_tokenCounter);

uint256 userBalance = balanceOf(msg.sender);
    s_tokenCounter ++;
    }
}


function publicMint(string memory tokenUri) public payable {
   
    require(time <= block.timestamp, "time not passed for normal people");
    require(msg.value >= 0.00001 ether);
    _safeMint(msg.sender,s_tokenCounter);
    s_tokenCounter ++;

}


function giveNft(address to, uint256 tokenId) public onlyOwner { 
    _safeMint(to,tokenId);
    }
        
 
function tokenURI(uint256 tokenId) public view override returns (string memory ) {
    return s_tokenToUri[tokenId];

}

function pauseMinting() public onlyOwner {
    s_time = Time.PAUSED;
}

function transfernft(address from, address to, uint256 tokenId) public onlyOwner {
     if(s_apprState == Appr.NOT_ALLOWED){
        revert Nft__mintingstopped();
    } else {
        transferFrom(from,to,tokenId);
    }
    
}

function widrawAmount() public onlyOwner {
    (bool callSuccess,) = payable(msg.sender).call{value: address(this).balance}("");
    require(callSuccess,"call failed");
}

}
