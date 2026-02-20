// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {console2} from "forge-std/console2.sol";
import {Token} from "../src/Token.sol";

contract Deploy is Script {
    address[] public clients;
    uint256 public amount = 100 * 1e18; // 100 tokens para cada

    function setUp() public {
        // Endereços padrão do Anvil para teste
        clients = [
            0x70997970C51812dc3A010C7d01b50e0d17dc79C8,
            0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC,
            0x90F79bf6EB2c4f870365E785982E1f101E93b906,
            0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65,
            0x23618e81E3f5cdF7f54C3d65f7FBc0aBf5B21E8f
        ];
    }

    function run() external {
        // Usa a primeira chave privada padrão do Anvil
        vm.startBroadcast(0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80);

        // Faz o deploy do Token com 1 milhão de suprimento total
        Token token = new Token(1_000_000 * 1e18);

        // O Loop que faz o trabalho duro
        for (uint256 i = 0; i < clients.length; i++) {
            token.transfer(clients[i], amount);
            console2.log("Saldo do cliente", i, "agora e:", token.balanceOf(clients[i]));
        }

        vm.stopBroadcast();
    }
}