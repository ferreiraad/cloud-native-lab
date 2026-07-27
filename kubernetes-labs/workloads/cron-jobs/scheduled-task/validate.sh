#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-batch"
JOB_NAME="data-processor"
CRONJOB_NAME="scheduled-processor"

echo "==> Validating scheduled-task lab..."

echo "--- Waiting for Job to complete..."
kubectl wait job/"${JOB_NAME}"   --namespace="${NAMESPACE}"   --for=condition=complete   --timeout=120s

echo "--- Checking CronJob exists..."
kubectl get cronjob "${CRONJOB_NAME}" --namespace="${NAMESPACE}" > /dev/null

echo "--- Job logs:"
kubectl logs -l job-name="${JOB_NAME}" --namespace="${NAMESPACE}" || true

echo ""
echo "==> Validation passed."
kubectl get jobs --namespace="${NAMESPACE}"
kubectl get cronjobs --namespace="${NAMESPACE}"
