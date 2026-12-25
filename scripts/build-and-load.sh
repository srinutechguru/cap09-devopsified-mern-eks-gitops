#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-v1.0.0}"
CLUSTER="${KIND_CLUSTER:-cka}"

docker build -t "srinutechguru/cap09-mern-backend:${TAG}" ./app/backend
docker build -t "srinutechguru/cap09-mern-frontend:${TAG}" ./app/frontend

kind load docker-image "srinutechguru/cap09-mern-backend:${TAG}" --name "${CLUSTER}"
kind load docker-image "srinutechguru/cap09-mern-frontend:${TAG}" --name "${CLUSTER}"

echo "[OK] Loaded backend & frontend (${TAG}) into KinD cluster '${CLUSTER}'."
