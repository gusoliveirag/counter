// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Saudacao {
    string public mensagem;

    constructor(string memory _mensagemInicial) {
        mensagem = _mensagemInicial;
    }

    function setMensagem(string memory _novaMensagem) public {
        mensagem = _novaMensagem;
    }
}