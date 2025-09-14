#!/usr/bin/env bash
set -e

echo "[seed] forcing import of workflows every boot..."

if [ -d "/seed/workflows" ]; then
  ls -la /seed/workflows || true
  n8n import:workflow --input=/seed/workflows || true
fi

echo "[seed] starting n8n..."
exec n8n
