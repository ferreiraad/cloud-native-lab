#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-observability"

echo "==> Cleaning up configure-probes lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
