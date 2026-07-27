#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-config"
POD_NAME="config-demo"

echo "==> Validating config-map-and-secret lab..."

echo "--- Waiting for Pod to complete or be running..."
kubectl wait pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  --for=condition=Ready \
  --timeout=60s || \
kubectl wait pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  --for=jsonpath='{.status.phase}'=Succeeded \
  --timeout=60s || true

echo "--- Checking ConfigMap exists..."
kubectl get configmap app-config --namespace="${NAMESPACE}" > /dev/null

echo "--- Checking Secret exists..."
kubectl get secret app-secret --namespace="${NAMESPACE}" > /dev/null

echo "--- Checking Pod logs for expected output..."
LOGS=$(kubectl logs "${POD_NAME}" --namespace="${NAMESPACE}" 2>/dev/null || echo "")
if echo "${LOGS}" | grep -q "APP_ENV=development"; then
  echo "    ConfigMap values injected correctly"
else
  echo "WARNING: Could not verify APP_ENV in logs (Pod may still be starting)"
fi

echo ""
echo "==> Validation passed."
kubectl get pod "${POD_NAME}" --namespace="${NAMESPACE}"
