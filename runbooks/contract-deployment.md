# Contract Deployment

## Prerequisites

- `stellar` CLI installed and configured
- Deployer account funded with XLM on target network
- Contract WASM built: `stellar contract build --optimize`

## Testnet

```bash
export STELLAR_DEPLOYER_SECRET="S..."
./scripts/deploy-contract.sh testnet
```

The script writes the deployment manifest to `stellarpass-contracts/deployments/testnet.json`.

## Mainnet

```bash
export STELLAR_DEPLOYER_SECRET="S..."
export STELLAR_MAINNET_RPC_URL="https://your-rpc-provider.example.com"
export UPGRADE_ADMIN="G..." # multisig address
./scripts/deploy-contract.sh mainnet
```

## Upgrade

1. Build new WASM.
2. Verify WASM hash matches expected.
3. Create upgrade proposal with changelog and review period.
4. Execute upgrade via multisig:
   ```bash
   stellar contract invoke --id CONTRACT_ID --source-account UPGRADE_ADMIN -- upgrade --wasm_hash NEW_HASH
   ```
