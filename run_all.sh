#!/bin/bash
set -e

echo "### 1. RUNNING COMMON SETUP ###"
bash ./common_setup.sh
echo "### COMMON SETUP COMPLETE ###"
sleep 5

echo "### 2. RUNNING ISTIO DEMO ###"
bash ./istio_install.sh
kubectl apply -f ./istio_demo.yaml
echo "### ISTIO DEMO SETUP COMPLETE ###"
echo "### To test, run the commands inside istio_test.sh ###"
sleep 5

echo "### 3. RUNNING ENVOY GATEWAY DEMO ###"
bash ./envoy_gateway_install.sh
kubectl apply -f ./envoy_demo.yaml
kubectl apply -f ./reference_grant.yaml
echo "### ENVOY GATEWAY DEMO SETUP COMPLETE ###"
echo "### To test, run the commands inside envoy_test.sh ###"
sleep 5


