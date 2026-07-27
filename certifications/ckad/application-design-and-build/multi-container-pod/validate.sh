#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-design"
POD_NAME="multi-container-pod"

echo "==> Validating multi-container Pod lab..."

echo "--- Checking Pod status..."
kubectl wait pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  --for=condition=Ready \
  --timeout=60s

echo "--- Checking container count..."
CONTAINER_COUNT=$(kubectl get pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{range .status.containerStatuses[*]}{.name}{"\n"}{end}' | wc -l)

if [ "${CONTAINER_COUNT}" -lt 2 ]; then
  echo "ERROR: Expected at least 2 containers, found ${CONTAINER_COUNT}"
  exit 1
fi

echo "--- Checking both containers are ready..."
NOT_READY=$(kubectl get pod "${POD_NAME}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{range .status.containerStatuses[*]}{.name}{" ready="}{.ready}{"\n"}{end}' \
  | grep "ready=false" || true)

if [ -n "${NOT_READY}" ]; then
  echo "ERROR: Some containers are not ready:"
  echo "${NOT_READY}"
  exit 1
fi

echo ""
echo "==> Validation passed."
echo "    Pod: ${POD_NAME}"
echo "    Namespace: ${NAMESPACE}"
kubectl get pod "${POD_NAME}" --namespace="${NAMESPACE}"
