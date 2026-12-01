# Base B20 stablecoin scripts

Foundry scripts that create B20 tokens on Base through the B20 factory precompile, plus the deployment records.

## What's here

- `script/CreateStablecoin.s.sol`: creates a USD stablecoin (6 decimals, minter role, 1,000,000 supply cap).
- `script/CreateToken.s.sol`: creates a B20 asset token (18 decimals, minter role, 1,000,000 supply cap).

## Deployments

| Token | Network | Address |
|---|---|---|
| Demo Dollar (DDLR), USD stablecoin | Base Sepolia and Base mainnet | `0xB2000000000000000000019e0Bb1ffcFdB2d7671` |
| My Token (MYT), asset token | Base Sepolia | `0xb200000000000000000000854CB2A1FFD2A9e489` |

The stablecoin resolved to the same address on both networks.

## Notes

- B20 tokens come from a protocol-level factory, not deployed contract code. These scripts need Base's Foundry build (`base-forge`); stock `forge` cannot simulate the B20 precompiles.
- A B20 variant must be activated on the target network, so check the Activation Registry first.
- Sign with an encrypted keystore (`--account <name>`). No private keys belong in this repo.

## Usage

```bash
source .env   # RPC_URL and ACCOUNT_ADDRESS (public values only)
base-forge script script/CreateStablecoin.s.sol --rpc-url $RPC_URL --account <keystore> --broadcast
```

Used to test [RecurringSplit](https://github.com/PraiseO2/recurring-split) against real B20 tokens.
