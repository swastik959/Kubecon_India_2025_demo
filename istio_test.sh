#!/bin/bash
# --- Test commands for Istio Demo ---

# Run this command first to get a shell inside the cluster:
kubectl run curl-test-istio -n demo-istio -it --rm --image=curlimages/curl -- /bin/sh

# Once inside the pod, run these commands:
# ====================================================================================
export ALICE_TOKEN="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjIyNDEwODE1MzksIm5iZiI6MTUxNDg1MTEzOSwicm9sZSI6Imd1ZXN0Iiwic3ViIjoiWVd4cFkyVT0ifQ.ja1bgvIt47393ba_WbSBm35NrUhdxM4mOVQN8iXz8lk"
export BOB_TOKEN="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjIyNDEwODE1MzksIm5iZiI6MTUxNDg1MTEzOSwicm9sZSI6ImFkbWluIiwic3ViIjoiWVd4cFkyVT0ifQ.veMeVDYlulTdieeX-jxFZ_tCmqQ_K8rwx2OktUHv5Z0"

# This request from Alice (guest) should be DENIED with a 403 Forbidden
echo "--- Testing with Alice's (guest) token. Expect RBAC: access denied ---"
curl -H "Authorization: Bearer $ALICE_TOKEN" -v -s http://billing-service.demo-istio/

# This request from Bob (admin) should be ALLOWED with a 200 OK
echo -e "\n\n--- Testing with Bob's (admin) token. Expect 200 OK ---"
curl -H "Authorization: Bearer $BOB_TOKEN" -v -s http://billing-service.demo-istio/

# Type 'exit' to leave the pod
# ====================================================================================
