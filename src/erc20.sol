// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts@5.4.0/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts@5.4.0/access/Ownable.sol";

contract HashirToken is ERC20, Ownable {

    constructor(uint256 initialSupply)
        ERC20("Hashir Token", "HSH")
        Ownable(msg.sender)
    {
        mint(msg.sender, initialSupply * 10 ** decimals());
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}

// ERC Standards
// ERC (Ethereum Request for Comments): Ethereum blockchain ke standards hain jo define karte hain ke tokens kaise create aur operate honge.

// ERC20 kya hai?
// ERC20 ek token standard hai jo Fungible Tokens banane ke liye use hota hai.
// Fungible ka matlab: Har token equal aur interchangeable hota hai.
// forge install OpenZeppelin/openzeppelin-contracts@v5.4.0
// 1. ERC20 – Fungible Tokens
// - Aise tokens jo equal aur interchangeable hote hain.
// - Har token ki value same hoti hai.
// - Example: USDT, USDC.
// - Use: Digital currencies aur utility tokens.