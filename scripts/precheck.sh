#!/bin/bash

OUTPUT="output/precheck.json"
STATUS="OK"

echo "Running precheck..."

docker ps >/dev/null 2>&1 || STATUS="FAIL"

if [ "$STATUS" != "OK" ]; then
  echo "Precheck failed"
  exit 1
fi

echo "{ \"status\": \"$STATUS\" }" > $OUTPUT
echo "Precheck passed"
