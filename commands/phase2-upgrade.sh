#!/usr/bin/env bash
# Phase 2: targeted upgrades based on the assessment (run ONCE)
AWS_DEFAULT_REGION=us-east-1 python3 invoke-api.py \
  --endpoint "$API_ENDPOINT" \
  --path "/jobs/batch" \
  --data '{
    "batchName": "fleet-upgrade-wave-1",
    "jobs": [
      {"source": "https://github.com/spring-projects/spring-petclinic", "command": "atx custom def exec -n AWS/java-version-upgrade -p /source/spring-petclinic --configuration \"additionalPlanContext=The target Java version to upgrade to is Java 21.\" -x -t"},
      {"source": "https://github.com/venuvasu/todoapilambda", "command": "atx custom def exec -n AWS/python-version-upgrade -p /source/todoapilambda --configuration \"additionalPlanContext=The target Python version to upgrade to is Python 3.13.\" -x -t"},
      {"source": "https://github.com/venuvasu/toapilambdanode16", "command": "atx custom def exec -n AWS/nodejs-version-upgrade -p /source/toapilambdanode16 --configuration \"additionalPlanContext=The target Node.js version to upgrade to is 22.\" -x -t"}
    ]
  }'
# Check progress:
# AWS_DEFAULT_REGION=us-east-1 python3 invoke-api.py --endpoint "$API_ENDPOINT" --method GET --path "/jobs/batch/$BATCH_ID"
