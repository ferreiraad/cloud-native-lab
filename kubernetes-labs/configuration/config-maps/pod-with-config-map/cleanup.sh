#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-config-lab"

echo "==> Cleaning up pod-with-config-map lab..."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
