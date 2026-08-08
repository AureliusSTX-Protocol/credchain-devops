# API Rollback

1. Identify last known-good deployment tag.
2. Redeploy API containers to that tag.
3. Run database migrations if schema changed backward-incompatibly (rare — prefer additive migrations).
4. Verify `/health` endpoint responds.
5. Verify indexer checkpoints are advancing.
6. Monitor for 10 minutes.
