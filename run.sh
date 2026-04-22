#!/bin/bash
set -e

echo "===== STARTING CONTAINERIZED UPGRADE ====="

./scripts/precheck.sh
python3 scripts/merge_config.py
./scripts/upgrade.sh
./scripts/postcheck.sh

echo "===== UPGRADE SUCCESSFUL ====="
