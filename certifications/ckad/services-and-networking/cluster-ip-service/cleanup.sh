#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-networking"

echo "==> Cleaning up cluster-ip-service lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
