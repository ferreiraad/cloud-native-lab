#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-workloads"
DEPLOYMENT="web-server"
SERVICE="web-server-svc"

echo "==> Validating web-deployment lab..."

echo "--- Waiting for rollout..."
kubectl rollout status deployment/"${DEPLOYMENT}"   --namespace="${NAMESPACE}"   --timeout=120s

echo "--- Checking replica count..."
READY=$(kubectl get deployment "${DEPLOYMENT}"   --namespace="${NAMESPACE}"   -o jsonpath='{.status.readyReplicas}')

if [ "${READY}" -lt 3 ]; then
  echo "ERROR: Expected 3 ready replicas, got ${READY}"
  exit 1
fi

echo "--- Checking Service..."
kubectl get service "${SERVICE}" --namespace="${NAMESPACE}" > /dev/null

echo "--- Checking endpoints..."
ENDPOINTS=$(kubectl get endpoints "${SERVICE}"   --namespace="${NAMESPACE}"   -o jsonpath='{.subsets[*].addresses}')

if [ -z "${ENDPOINTS}" ]; then
  echo "ERROR: Service '${SERVICE}' has no endpoints."
  exit 1
fi

echo ""
echo "==> Validation passed."
kubectl get deployment "${DEPLOYMENT}" --namespace="${NAMESPACE}"
kubectl get service "${SERVICE}" --namespace="${NAMESPACE}"
kubectl get endpoints "${SERVICE}" --namespace="${NAMESPACE}"
