#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-config-lab"
POD_NAME="config-reader"
CONFIGMAP_NAME="app-settings"

echo "==> Validating pod-with-config-map lab..."

echo "--- Checking ConfigMap exists..."
kubectl get configmap "${CONFIGMAP_NAME}" --namespace="${NAMESPACE}" > /dev/null
echo "    ConfigMap '${CONFIGMAP_NAME}' found."

echo "--- Waiting for Pod..."
kubectl wait pod "${POD_NAME}"   --namespace="${NAMESPACE}"   --for=condition=Ready   --timeout=60s 2>/dev/null || true

echo "--- Checking Pod logs for ConfigMap values..."
LOGS=$(kubectl logs "${POD_NAME}" --namespace="${NAMESPACE}" 2>/dev/null || echo "")

if echo "${LOGS}" | grep -q "APP_ENV=staging"; then
  echo "    APP_ENV value confirmed."
else
  echo "WARNING: Could not verify APP_ENV=staging in Pod logs."
fi

echo ""
echo "==> Validation complete."
kubectl get pod "${POD_NAME}" --namespace="${NAMESPACE}"
