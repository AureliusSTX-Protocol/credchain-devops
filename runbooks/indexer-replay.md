# Indexer Replay

Full replay from genesis or a specific ledger:

```bash
# Set target ledger in .env
INDEXER_START_LEDGER=0

# Start replay
./scripts/deploy-indexer.sh staging --replay
```

Or directly:

```bash
cd ../stellarpass-api
npm run indexer:replay
```

Partial replay (gap fill):

1. Stop worker.
2. Update checkpoint to target ledger in database.
3. Restart worker — it resumes from updated checkpoint.
