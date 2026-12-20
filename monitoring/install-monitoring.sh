#!/usr/bin/env bash
set -Eeuo pipefail

NAMESPACE="${NAMESPACE:-monitoring}"
RELEASE_NAME="${RELEASE_NAME:-kube-prometheus-stack}"
CHART_VERSION="${CHART_VERSION:-96.9.1}"
STORAGE_CLASS="${STORAGE_CLASS:-gp2}"

command -v kubectl >/dev/null 2>&1 || {
  echo "ERROR: kubectl is not installed." >&2
  exit 1
}

command -v helm >/dev/null 2>&1 || {
  echo "ERROR: Helm is not installed." >&2
  exit 1
}

echo "===== CHECK KUBERNETES CONNECTION ====="
kubectl cluster-info

echo "===== CHECK STORAGE CLASS ====="
kubectl get storageclass "$STORAGE_CLASS"

echo "===== ADD PROMETHEUS HELM REPOSITORY ====="
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts --force-update
helm repo update

echo "===== CREATE MONITORING NAMESPACE ====="
kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

echo "===== INSTALL KUBE-PROMETHEUS-STACK ====="
helm upgrade --install "$RELEASE_NAME" prometheus-community/kube-prometheus-stack \
  --namespace "$NAMESPACE" \
  --version "$CHART_VERSION" \
  --set grafana.persistence.enabled=true \
  --set grafana.persistence.storageClassName="$STORAGE_CLASS" \
  --set grafana.persistence.size=5Gi \
  --set prometheus.prometheusSpec.retention=7d \
  --set prometheus.prometheusSpec.storageSpec.volumeClaimTemplate.spec.storageClassName="$STORAGE_CLASS" \
  --set prometheus.prometheusSpec.storageSpec.volumeClaimTemplate.spec.resources.requests.storage=20Gi \
  --set alertmanager.alertmanagerSpec.storage.volumeClaimTemplate.spec.storageClassName="$STORAGE_CLASS" \
  --set alertmanager.alertmanagerSpec.storage.volumeClaimTemplate.spec.resources.requests.storage=2Gi \
  --wait \
  --timeout 15m

echo "===== MONITORING PODS ====="
kubectl get pods -n "$NAMESPACE" -o wide

echo "===== MONITORING SERVICES ====="
kubectl get services -n "$NAMESPACE"

echo "===== PERSISTENT VOLUME CLAIMS ====="
kubectl get pvc -n "$NAMESPACE"

echo "Monitoring installation completed."
