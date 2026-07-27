#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-config"

echo "==> Cleaning up config-map-and-secret lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
