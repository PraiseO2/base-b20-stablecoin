// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";

import {B20Constants} from "base-std/lib/B20Constants.sol";
import {B20FactoryLib} from "base-std/lib/B20FactoryLib.sol";
import {IB20Factory} from "base-std/interfaces/IB20Factory.sol";
import {StdPrecompiles} from "base-std/StdPrecompiles.sol";

contract CreateStablecoin is Script {
    function run() external returns (address token) {
        address account = vm.envAddress("ACCOUNT_ADDRESS");

        // A different salt than the first token used, so this doesn't
        // collide with the one already created.
        bytes32 salt = keccak256("recurring-split-stablecoin");

        // Stablecoins take a currency code instead of a decimals number,
        // and are always fixed at 6 decimals, not something we choose.
        bytes memory params = B20FactoryLib.encodeStablecoinCreateParams("Demo Dollar", "DDLR", account, "USD");

        bytes[] memory initCalls = new bytes[](2);
        initCalls[0] = B20FactoryLib.encodeGrantRole(B20Constants.MINT_ROLE, account);
        initCalls[1] = B20FactoryLib.encodeUpdateSupplyCap(1_000_000e6);

        vm.startBroadcast();
        token = StdPrecompiles.B20_FACTORY.createB20(IB20Factory.B20Variant.STABLECOIN, salt, params, initCalls);
        vm.stopBroadcast();

        console.log("Stablecoin created at:", token);
    }
}
