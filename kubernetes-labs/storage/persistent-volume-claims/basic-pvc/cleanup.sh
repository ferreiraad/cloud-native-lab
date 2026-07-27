#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-storage"

echo "==> Cleaning up basic-pvc lab..."
echo "WARNING: This will delete the PVC and any dynamically provisioned PV."
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
echo "==> Cleanup complete."
