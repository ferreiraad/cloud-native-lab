#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-workloads"

echo "==> Cleaning up web-deployment lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
