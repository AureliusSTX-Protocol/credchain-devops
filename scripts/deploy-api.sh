#!/usr/bin/env bash
set -euo pipefail

STAGE="${1:-staging}"

echo "Deploying StellarPass API to $STAGE..."
echo "Building API..."

cd ../stellarpass-api
npm ci
npm run build

echo "Building and pushing Docker image..."
docker build -t stellarpass-api:latest .
echo "Deploy to $STAGE complete. (Add your registry push and container deployment commands here.)"
