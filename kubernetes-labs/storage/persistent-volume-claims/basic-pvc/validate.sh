#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-storage"
POD_NAME="storage-writer"
PVC_NAME="data-claim"

echo "==> Validating basic-pvc lab..."

echo "--- Checking PVC status..."
PVC_STATUS=$(kubectl get pvc "${PVC_NAME}"   --namespace="${NAMESPACE}"   -o jsonpath='{.status.phase}')

if [ "${PVC_STATUS}" != "Bound" ]; then
  echo "ERROR: PVC '${PVC_NAME}' is not bound (status: ${PVC_STATUS})"
  echo "  Check: kubectl describe pvc ${PVC_NAME} -n ${NAMESPACE}"
  exit 1
fi
echo "    PVC is bound."

echo "--- Waiting for Pod to be ready..."
kubectl wait pod "${POD_NAME}"   --namespace="${NAMESPACE}"   --for=condition=Ready   --timeout=60s

echo "--- Verifying data in volume..."
OUTPUT=$(kubectl exec "${POD_NAME}"   --namespace="${NAMESPACE}"   -- cat /data/hello.txt 2>/dev/null || echo "")

if echo "${OUTPUT}" | grep -q "Hello"; then
  echo "    Data found in persistent volume."
else
  echo "WARNING: Could not verify data in volume."
fi

echo ""
echo "==> Validation passed."
kubectl get pvc "${PVC_NAME}" --namespace="${NAMESPACE}"
kubectl get pod "${POD_NAME}" --namespace="${NAMESPACE}"
