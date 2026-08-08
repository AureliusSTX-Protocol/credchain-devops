#!/usr/bin/env bash
set -euo pipefail

STAGE="${1:-staging}"

echo "Deploying StellarPass App to $STAGE..."
cd ../stellarpass-app
npm ci
npm run build

echo "Deploy to $STAGE complete. (Add your CDN/static host deploy command here.)"
