#!/bin/bash
# --- Part 1: The Foundation (Common Setup) ---

echo "--- 1. Creating kind cluster ---"
kind create cluster --image kindest/node:v1.31.1 --wait 1m

echo "--- 2. Installing cert-manager ---"
helm install cert-manager \
  --namespace cert-manager --create-namespace \
  --wait \
  --repo https://charts.jetstack.io cert-manager \
  --set crds.enabled=true

echo "--- 3. Creating self-signed ClusterIssuer ---"
kubectl apply -f - <<EOF
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: selfsigned-issuer
spec:
  selfSigned: {}
EOF

echo "--- 4. Installing Kyverno Authz Server ---"
helm install kyverno-authz-server \
  --namespace kyverno --create-namespace \
  --wait  \
  --repo https://kyverno.github.io/kyverno-envoy-plugin kyverno-authz-server \
  --set certificates.certManager.issuerRef.group=cert-manager.io \
  --set certificates.certManager.issuerRef.kind=ClusterIssuer \
  --set certificates.certManager.issuerRef.name=selfsigned-issuer

echo "--- Common Setup Complete ---"
