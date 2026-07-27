#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-observability"
POD_NAME="probe-demo"

echo "==> Validating configure-probes lab..."

echo "--- Waiting for Pod to be ready..."
kubectl wait pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  --for=condition=Ready \
  --timeout=60s

echo "--- Checking probe configuration..."
LIVENESS=$(kubectl get pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{.spec.containers[0].livenessProbe}')

if [ -z "${LIVENESS}" ]; then
  echo "ERROR: Liveness probe not configured"
  exit 1
fi

READINESS=$(kubectl get pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{.spec.containers[0].readinessProbe}')

if [ -z "${READINESS}" ]; then
  echo "ERROR: Readiness probe not configured"
  exit 1
fi

echo ""
echo "==> Validation passed."
kubectl get pod "${POD_NAME}" --namespace="${NAMESPACE}"
