#!/bin/bash

mkdir -p /logs/verifier

pytest /tests/test_outputs.py -rA > /logs/verifier/test-stdout.txt 2>&1
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

cat > /logs/verifier/ctrf.json <<EOF
{
  "results": {
    "tool": {
      "name": "pytest"
    },
    "summary": {
      "tests": 1,
      "passed": $([ "$STATUS" -eq 0 ] && echo 1 || echo 0),
      "failed": $([ "$STATUS" -eq 0 ] && echo 0 || echo 1)
    },
    "tests": []
  }
}
EOF

exit "$STATUS"