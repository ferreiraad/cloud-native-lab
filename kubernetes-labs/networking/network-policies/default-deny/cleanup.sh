#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-netpol"

echo "==> Cleaning up default-deny NetworkPolicy lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
