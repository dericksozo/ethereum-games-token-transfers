// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "sim-idx-sol/Simidx.sol";
import "sim-idx-generated/Generated.sol";
import "./EthereumGamesTokenListener.sol";

contract Triggers is BaseTriggers {
    function triggers() external virtual override {
        EthereumGamesTokenListener listener = new EthereumGamesTokenListener();
        addTrigger(
            chainContract(Chains.Ethereum, 0x3fC29836E84E471a053D2D9E80494A867D670EAD),
            listener.triggerOnTransferEvent()
        );
    }
}
