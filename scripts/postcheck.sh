#!/bin/bash

OUTPUT="output/postcheck.json"
STATUS="OK"

echo "Running postcheck..."

sleep 5

curl -s http://localhost:8080 >/dev/null || STATUS="FAIL"

echo "{ \"status\": \"$STATUS\" }" > $OUTPUT

if [ "$STATUS" != "OK" ]; then
  echo "Postcheck failed"
  exit 1
fi

echo "Postcheck passed"
