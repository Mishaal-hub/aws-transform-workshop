# Module 2: Codebase Analysis Findings

Tool: `AWS/comprehensive-codebase-analysis` (AWS Transform custom), run on the `scientific-processor` sample, a Python AWS Lambda app deployed with SAM.

## Output

- ATX generated an `ATXDocumentation/` folder: **29 Markdown files, 1,533 lines added**, across 7 categories (architecture, analysis, diagrams, migration, reference, specialized, technical-debt) plus three top-level files.
- Verified with `find ATXDocumentation -name "*.md" | wc -l` (a plain `ls *.md` only counts the top-level files).
- ATX committed the folder on its result-staging branch. The commit message states it was produced by static analysis only, so no build was run.

## Reference sample vs. my run

The workshop walkthrough analyzes the **original** Python 3.9 sample. I ran the analysis **after Module 1**, so my report describes the already-upgraded code and looks different:

| | Workshop reference (original code) | My run (upgraded code) |
|---|---|---|
| Total findings | 16 | 16 |
| Severity split | 2 High, 4 Medium, 10 Low | 2 High, 2 Medium, 12 Low |
| Runtime | Lambda `python3.9`, deprecated | Python 3.12 (security-only phase, not EOL) |
| NumPy | `numpy==1.21.6` (CVE-2021-34141, blocks Python 3.11+) | 2.2.6 (latest was 2.5.5) |
| Known CVEs | Yes (NumPy) | None (OSV scan: numpy 2.2.6, moto 5.1.22) |
| Suggested managed transformations | `AWS/python-version-upgrade`, `AWS/unit-test-generation` | `AWS/python-version-upgrade` (3.12 to 3.13/3.14); `AWS/unit-test-generation` for missing tests |

## My technical-debt findings (16)

- **High (2):** Python 3.12 is in its security-only phase, and a test hard-codes `'3.12'`. ATX rates these High because of its fixed priority order (runtimes first), not because anything is broken.
- **Medium (2):** NumPy behind the latest release; `boto3` unpinned.
- **Low (12):** unused `moto` and `requests`, unpinned `pytest`, CI installs that differ from the test spec, and similar items.

## My security findings (8)

1 Medium, 7 Low, no critical issues.

- **Controls already present:** read-only S3 access, IAM-authenticated invocation only, no hard-coded credentials, payload not logged, no `eval`/`exec`/`pickle`.
- **S-06 (Medium):** unpinned `boto3` and transitive `urllib3`, so builds are not reproducible.
- **S-01, S-02:** IAM policy uses `Resource: "*"` and lists `s3:HeadObject`, which is not a real IAM action.
- **S-03:** `str(e)` is returned to callers, which can leak bucket names and internal errors.
- **S-05, S-08:** no input-size limit and no bucket allow-list.

## Remediation plan

16 actions (R-01 to R-16). The fixes are small: pin dependencies, scope the IAM resource, return generic error messages (log details server-side), and validate the input list.

## Project overview

One directly invoked Lambda running NumPy statistics, normalization and percentiles, plus read-only S3 operations. 19 unit tests across 2 files.

## Takeaway

Severity labels depend on the tool's rules, so read them in context. Analyzing after the upgrade also shows what remains once the big debt is gone.
