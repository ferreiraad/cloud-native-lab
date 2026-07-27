#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-design"

echo "==> Cleaning up multi-container Pod lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
