#!/usr/bin/env bash
set -euo pipefail

NETWORK="${1:-testnet}"

if [ "$NETWORK" = "testnet" ]; then
  RPC_URL="https://soroban-testnet.stellar.org"
  NETWORK_PASSPHRASE="Test SDF Network ; September 2015"
  FRIENDBOT_URL="https://friendbot.stellar.org"
elif [ "$NETWORK" = "mainnet" ]; then
  RPC_URL="${STELLAR_MAINNET_RPC_URL:?STELLAR_MAINNET_RPC_URL required}"
  NETWORK_PASSPHRASE="Public Global Stellar Network ; September 2015"
  FRIENDBOT_URL=""
else
  echo "Unknown network: $NETWORK"; exit 1
fi

WASM_PATH="../stellarpass-contracts/target/wasm32v1-none/release/stellarpass_contract.wasm"
if [ ! -f "$WASM_PATH" ]; then
  echo "WASM not found at $WASM_PATH. Run 'stellar contract build --optimize' in stellarpass-contracts first."
  exit 1
fi

SOURCE_ACCOUNT="${STELLAR_DEPLOYER_SECRET:?STELLAR_DEPLOYER_SECRET env var required (seed phrase or secret key)}"
UPGRADE_ADMIN="${UPGRADE_ADMIN:-$SOURCE_ACCOUNT}"

echo "Deploying StellarPass contract to $NETWORK..."
echo "RPC: $RPC_URL"

DEPLOY_OUTPUT=$(stellar contract deploy \
  --wasm "$WASM_PATH" \
  --source-account "$SOURCE_ACCOUNT" \
  --rpc-url "$RPC_URL" \
  --network-passphrase "$NETWORK_PASSPHRASE" \
  -- \
  --upgrade_admin "$UPGRADE_ADMIN" 2>&1)

CONTRACT_ID=$(echo "$DEPLOY_OUTPUT" | grep -oP 'C[A-Z0-9]{55,56}' | head -1)

if [ -z "$CONTRACT_ID" ]; then
  echo "Failed to extract contract ID from deploy output:"
  echo "$DEPLOY_OUTPUT"
  exit 1
fi

echo "Deployed contract: $CONTRACT_ID"

WASM_HASH=$(stellar contract install \
  --wasm "$WASM_PATH" \
  --source-account "$SOURCE_ACCOUNT" \
  --rpc-url "$RPC_URL" \
  --network-passphrase "$NETWORK_PASSPHRASE" 2>&1 | grep -oP 'wasm hash: \K[0-f]+' || echo "")

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

cat > "../stellarpass-contracts/deployments/${NETWORK}.json" << EOF
{
  "\$schema": "./schema.json",
  "network": "${NETWORK}",
  "contract_id": "${CONTRACT_ID}",
  "wasm_hash": "${WASM_HASH}",
  "spec_version": "1.0.0",
  "deploy_tx_hash": "",
  "deployed_at": "${TIMESTAMP}",
  "upgrade_admin": "${UPGRADE_ADMIN}"
}
EOF

echo "Deployment manifest written to stellarpass-contracts/deployments/${NETWORK}.json"
echo "Done."
