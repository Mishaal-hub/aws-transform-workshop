#!/usr/bin/env bash
# Phase 1: bulk codebase assessment (run ONCE; batch runs cost money)
# Requires the atx-factory stack. API_ENDPOINT comes from its CloudFormation outputs.
export API_ENDPOINT=$(aws cloudformation describe-stacks \
  --stack-name atx-factory \
  --query 'Stacks[0].Outputs[?OutputKey==`ApiEndpoint`].OutputValue' \
  --output text --region us-east-1)

AWS_DEFAULT_REGION=us-east-1 python3 invoke-api.py \
  --endpoint "$API_ENDPOINT" \
  --path "/jobs/batch" \
  --data '{
    "batchName": "codebase-analysis-2026",
    "jobs": [
      {"source": "https://github.com/venuvasu/todoapilambda", "command": "atx custom def exec -n AWS/comprehensive-codebase-analysis -p /source/todoapilambda -x -t"},
      {"source": "https://github.com/venuvasu/toapilambdanode16", "command": "atx custom def exec -n AWS/comprehensive-codebase-analysis -p /source/toapilambdanode16 -x -t"}
    ]
  }'
# Then: export BATCH_ID="<batchId from the response>"
