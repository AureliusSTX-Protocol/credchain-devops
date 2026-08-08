# Database Restore

1. Stop indexer worker.
2. Restore from latest backup.
3. Verify checkpoint table contains expected ledger.
4. Restart indexer worker (it will resume from checkpoint).
5. Verify `/health` endpoint reports healthy database.
