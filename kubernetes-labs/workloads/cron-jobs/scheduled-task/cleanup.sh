#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-batch"

echo "==> Cleaning up scheduled-task lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
