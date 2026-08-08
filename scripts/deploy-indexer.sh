#!/usr/bin/env bash
set -euo pipefail

STAGE="${1:-staging}"
REPLAY="${2:-}"

echo "Deploying StellarPass Indexer to $STAGE..."
cd ../stellarpass-api

if [ "$REPLAY" = "--replay" ]; then
  echo "Starting indexer in replay mode..."
  npm run indexer:replay
else
  echo "Starting indexer worker..."
  npm run indexer
fi
