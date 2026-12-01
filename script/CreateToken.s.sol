// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";

import {B20Constants} from "base-std/lib/B20Constants.sol";
import {B20FactoryLib} from "base-std/lib/B20FactoryLib.sol";
import {IB20Factory} from "base-std/interfaces/IB20Factory.sol";
import {StdPrecompiles} from "base-std/StdPrecompiles.sol";

contract CreateToken is Script {
    function run() external returns (address token) {
        // The account that becomes both admin and minter for this quickstart token.
        address account = vm.envAddress("ACCOUNT_ADDRESS");

        // Arbitrary entropy that fixes this token's deterministic address —
        // same underlying idea as the nonce that fixed BatchPayments' address,
        // except here YOU pick the input instead of it being assigned automatically.
        bytes32 salt = keccak256("my-first-b20");

        // Packs name, symbol, admin address, and decimals into exactly the
        // calldata shape the precompile expects. This has to go through
        // B20FactoryLib specifically — hand-rolling this encoding yourself
        // gets flatly rejected rather than silently accepted wrong.
        bytes memory params = B20FactoryLib.encodeAssetCreateParams("My Token", "MYT", account, 18);

        // Config applied atomically WITH creation, not after — there's no gap
        // where the token exists but is unconfigured.
        bytes[] memory initCalls = new bytes[](2);
        initCalls[0] = B20FactoryLib.encodeGrantRole(B20Constants.MINT_ROLE, account);
        initCalls[1] = B20FactoryLib.encodeUpdateSupplyCap(1_000_000e18);

        vm.startBroadcast();
        // The factory precompile: one fixed address, identical on every
        // network, that creates fully-configured B20 tokens in a single call.
        token = StdPrecompiles.B20_FACTORY.createB20(IB20Factory.B20Variant.ASSET, salt, params, initCalls);
        vm.stopBroadcast();

        console.log("B20 token created at:", token);
    }
}
