// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract WahyuCoin is ERC20Capped, ERC20Burnable {
    address payable public owner;
    uint256 public blockReward;

    constructor(uint256 cap, uint256 reward) 
        ERC20("WahyuCoin", "WYC") 
        ERC20Capped(cap * 10**18)
    {
        owner = payable(msg.sender);
        _mint(owner, 70000000 * 10**18); 
        blockReward = reward * 10**18;
    }

    function _mint(address account, uint256 amount) 
        internal 
        virtual 
        override(ERC20Capped, ERC20) 
    {
        super._mint(account, amount);
    }

    function mintReward(address account) public onlyOwner {
        _mint(account, blockReward);
    }

    function destroy() public onlyOwner {
        selfdestruct(owner);
    }

    modifier onlyOwner {
        require(msg.sender == owner, "Only the owner can call this function");
        _;
    }
}