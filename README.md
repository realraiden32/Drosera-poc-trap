# Drosera-poc-trap
My drosera proof of concept trap
# Drosera Faucet Drain Detection Trap (PoC)

A simple Drosera trap that detects when the balance of a wallet suddenly drops by a threshold amount.

## Files
- `contracts/FaucetDrainTrap.sol` — the trap contract
- `contracts/FaucetDrainResponse.sol` — response emitter contract
- `drosera.toml` — trap configuration file

## What it does
- Monitors an ERC-20 test token balance of a wallet.
- If the balance drops by more than a threshold, Drosera triggers a response.
- The response emits an on-chain alert event.

## Deployment
Deploy the response contract first → then the trap → then update `drosera.toml`.

## Usage
Send small test tokens to the monitored wallet.  
If drained, the trap triggers an event via Drosera.