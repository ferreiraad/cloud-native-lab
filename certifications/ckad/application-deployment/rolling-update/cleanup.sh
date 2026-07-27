#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-deployment"

echo "==> Cleaning up rolling-update lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
