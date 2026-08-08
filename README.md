# StellarPass DevOps

Infrastructure, deployment automation, monitoring, and runbooks for the StellarPass protocol.

## Environments

| Environment | Network | Purpose |
|---|---|---|
| Local | Standalone / Testnet | Development |
| Staging | Testnet | Integration testing |
| Production | Mainnet | Live protocol |

## Quick Start (Local)

```bash
# Start StellarPass API + PostgreSQL
docker compose up -d

# Deploy contract to testnet
./scripts/deploy-contract.sh testnet
```

## Deployments

### Contract

```bash
# Build and deploy contract
cd ../stellarpass-contracts
stellar contract build --optimize
./scripts/deploy-contract.sh testnet
```

Deployment manifests are stored in each repository's `deployments/` directory.

### API

```bash
# Deploy API to staging
./scripts/deploy-api.sh staging

# Deploy indexer worker
./scripts/deploy-indexer.sh staging
```

### App

```bash
# Build and deploy static app
./scripts/deploy-app.sh staging
```

## Monitoring

Monitor these metrics:

- API request rate, latency, error rate
- Indexer checkpoint lag (latest indexed ledger vs network head)
- Indexer event processing failures
- Database connection pool saturation
- Webhook verification failure rate

## Runbooks

- [Contract Deployment](./runbooks/contract-deployment.md)
- [API Rollback](./runbooks/api-rollback.md)
- [Database Restore](./runbooks/database-restore.md)
- [Indexer Replay](./runbooks/indexer-replay.md)
- [Incident Response](./runbooks/incident-response.md)

## Environment Variables (references only)

Secrets must never be committed. Use a secret manager.

| Variable | Purpose |
|---|---|
| `STELLAR_DEPLOYER_SECRET` | Deployer account seed |
| `STELLAR_CONTRACT_ID` | Deployed contract ID |
| `DATABASE_URL` | PostgreSQL connection string |
| `DISCORD_WEBHOOK_SECRET` | Discord webhook shared secret |
| `API_DEPLOY_KEY` | API deployment credentials |
