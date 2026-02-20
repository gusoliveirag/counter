// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "solady/tokens/ERC20.sol";

contract Token is ERC20 {
    // Definimos o nome e o símbolo do seu token
    function name() public pure override returns (string memory) {
        return "Gustavo Token";
    }

    function symbol() public pure override returns (string memory) {
        return "GTK";
    }

    // O construtor recebe quanto você quer criar de moedas inicialmente
    constructor(uint256 amountInicial) {
        // Multiplicamos por 1e18 porque o Solidity não tem casas decimais
        _mint(msg.sender, amountInicial * 1e18);
    }
}