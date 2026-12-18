# Module 3: Batch Run Log

Both batches ran through the scaled-execution-containers solution (API Gateway → Lambda → AWS Batch → Fargate), with results written to S3.

## Batch 1: assessment (`codebase-analysis-2026`)

- 2 jobs: `todoapilambda` and `toapilambdanode16` (`AWS/comprehensive-codebase-analysis`)
- Status moved SUBMITTED → STARTING → RUNNING → COMPLETE
- Result: **2 of 2 succeeded, 0 failed**, finished in about 15 minutes
- `progress` stayed at 0.0 until the first job finished, so `statusCounts` was the reliable signal.

## Batch 2: upgrades (`fleet-upgrade-wave-1`)

- 3 jobs, each running only the transformation its repo needed
- Result: **3 of 3 succeeded, 0 failed**

| Repository | Transformation | Validation summary |
|---|---|---|
| todoapilambda | `AWS/python-version-upgrade` (3.8 → 3.13) | Ran on Python 3.13.13, flake8 clean, **32/32 tests pass** (same 32 as the 3.8 baseline). Only unused imports and one unused variable were removed; no assertions changed. All criteria PASS. |
| toapilambdanode16 | `AWS/nodejs-version-upgrade` (16 → 22) | Node v22.24.0, `npm ci` with 0 vulnerabilities, lint 0 errors and 1 warning (the project's own `no-console` rule), **17/17 tests pass**. Deprecated `eslint-config-standard` and `eslint-plugin-import` replaced by `neostandard`. No CI/CD in the repo. |
| spring-petclinic | `AWS/java-version-upgrade` (17 → 21) | **Status: PASS**, no unmet criteria, no required actions. ATX skipped a few dependency versions (e.g. Spring Boot 3.2.12, Jackson 2.15.2) because they would have been downgrades, which its guardrails forbid. |

## Output layout in S3

One folder per job under `transformations/`, for example `todoapilambda-python-version-upgrade/<run-id>/logs/custom/<id>/artifacts/validation_summary.md`.

## Mistakes and lessons

- I pasted a placeholder into `BATCH_ID` and got `"Batch not found"`. The real ID was in the submit response.
- A stray `\ \` in a multi-line command still worked, but it is cleaner without it.
- Batch jobs cost money (agent-minutes), so submit each batch once.
- `git remote -v` showed no remote on the sample, so jobs had to use public repo URLs instead.
