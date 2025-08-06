#!/bin/bash
# --- Part 3: Install Envoy Gateway ---

echo "--- Installing Envoy Gateway ---"
helm install envoy-gateway \
  --namespace envoy-gateway-system --create-namespace \
  --wait \
  --version v1.2.2 oci://docker.io/envoyproxy/gateway-helm

echo "--- Envoy Gateway installation complete ---"
