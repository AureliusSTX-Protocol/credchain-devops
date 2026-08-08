# StellarPass DevOps

Deployment and operations tooling for the complete StellarPass system.

This repository does not contain product logic. It coordinates the environments and release flow for the contract, API/indexer, frontend, and documentation sites.

## System It Operates

| Component | Deployed responsibility |
|---|---|
| `stellarpass-contracts` | Soroban source of truth for communities and access |
| `stellarpass-api` | API server, PostgreSQL read model, and event indexer |
| `stellarpass-app` | Static admin/member frontend |
| `stellarpass-sdk` | Published integration package, released from its own repo |
| `stellarpass-docs` | Product and technical documentation |

## Environments

| Environment | Stellar network | Purpose |
|---|---|---|
| Local | Local services/testnet | Developer workflow and seeded data |
| Staging | Testnet | Shared integration and reviewer validation |
| Production | Mainnet | Live deployment after security review |

Every environment needs an explicit mapping of network, RPC URL, contract ID, API URL, app URL, and release versions. Never infer production configuration from testnet values.

## Local Stack

The Compose file starts the API and PostgreSQL. The app runs separately because it is a Next.js static frontend.

```bash
docker compose up -d

cd ../stellarpass-api
npm install
npm run migrate:dev
npm run dev

cd ../stellarpass-app
npm install
npm run dev
```

## Deployment Order

1. Build and deploy `stellarpass-contracts`.
2. Record the contract ID, WASM hash, and spec version.
3. Configure `stellarpass-api` with the contract ID and run migrations.
4. Start the indexer and verify checkpoint progress.
5. Deploy the API service.
6. Deploy `stellarpass-app` with matching network, contract, SDK, and API configuration.
7. Run create → grant → verify → revoke integration checks.

## Scripts

| Script | Scope |
|---|---|
| `deploy-contract.sh` | Build/deploy the contract and write a network manifest |
| `deploy-api.sh` | Build the API container; provider-specific publishing is the deployment handoff |
| `deploy-indexer.sh` | Start the indexer or replay process for an environment |
| `deploy-app.sh` | Build the static frontend; provider-specific hosting is the deployment handoff |

The API and app scripts intentionally stop at build/container handoff until a hosting provider, registry, and secret manager are selected.

## Operations

- [Contract deployment](./runbooks/contract-deployment.md)
- [API rollback](./runbooks/api-rollback.md)
- [Database restore](./runbooks/database-restore.md)
- [Indexer replay](./runbooks/indexer-replay.md)
- [Incident response](./runbooks/incident-response.md)

Monitor API health, database availability, indexer lag, event failures, webhook failures, deployment provenance, and contract upgrade activity.

## Secrets

Secrets must live in the selected CI/hosting secret manager, never in this repository:

- `STELLAR_DEPLOYER_SECRET`
- `UPGRADE_ADMIN`
- `STELLAR_MAINNET_RPC_URL`
- `DATABASE_URL`
- `DISCORD_WEBHOOK_SECRET`
- Hosting/registry credentials

## Related Repositories

- [`stellarpass-contracts`](https://github.com/StellarPass/stellarpass-contracts): deployment artifact source.
- [`stellarpass-api`](https://github.com/StellarPass/stellarpass-api): API/indexer runtime.
- [`stellarpass-app`](https://github.com/StellarPass/stellarpass-app): static frontend runtime.
- [`stellarpass-docs`](https://github.com/StellarPass/stellarpass-docs): release and operations documentation.

## License

MIT
