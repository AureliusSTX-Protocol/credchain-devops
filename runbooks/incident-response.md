# Incident Response

## Severity Levels

| Level | Condition | Response |
|---|---|---|
| P1 | API down, access verification failing | Immediate response |
| P2 | Indexer lag > 5 minutes | Within 1 hour |
| P3 | Non-critical feature degraded | Next business day |

## Response Steps

1. **Assess**: Check `/health`, monitoring dashboards, logs.
2. **Contain**: If database or contract issue, prevent cascading failures.
3. **Fix**: Apply fix or rollback.
4. **Verify**: Confirm recovery via health checks and smoke tests.
5. **Post-mortem**: Document root cause, timeline, and prevention.

## Emergency Contacts

- Contract upgrade: multisig signers
- Database: DBA on-call
- Infrastructure: DevOps on-call
