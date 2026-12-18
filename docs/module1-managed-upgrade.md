# Module 1.2: AWS-Managed Transformation (Python 3.9 → 3.12)

Target: the `scientific-processor` sample, a Python 3.9 AWS SAM Lambda application with 5 unit tests.

## Command shape

```bash
cd /workshop-samples/scientific-processor
atx custom def exec \
  -n AWS/python-version-upgrade \
  -p . \
  -c "python -m pytest tests/ -v" \
  -g "additionalPlanContext=The target Python version to upgrade to is Python 3.12" \
  -x \
  -t
```

| Flag | Purpose |
|---|---|
| `-n` | AWS-managed transformation to run |
| `-p .` | Project directory |
| `-c` | Validation command run after the changes |
| `-g additionalPlanContext=...` | Target version, required for version upgrades in non-interactive mode |
| `-x` | Execute without a confirmation prompt |
| `-t` | Trust all tools (no per-step approvals) |

## How the run works

Explore → Plan → Execute → Validate → Commit. ATX commits to a new branch (`atx-result-staging-<session-id>`), so the original branch is untouched. Session artifacts, including `validation_summary.md` and `git_instructions.md`, are written under `~/.aws/atx/custom/<session-id>/artifacts/`.

## What it changed (7 files, +7 / −9 lines, one commit)

| File | Change |
|---|---|
| `template.yaml` | Lambda runtime → `python3.12` |
| `buildspec.yml` | CodeBuild Python 3.9 → 3.12 |
| `requirements.txt` | numpy 1.21.6 → **2.2.6** |
| `tests/requirements.txt` | moto 3.1.19 → **5.1.22** |
| `README.md` | Python 3.12+ and numpy 2.2.6 noted |
| `tests/unit/test_processor.py` | Version assertion updated to 3.12; unused `json` import removed |
| `src/api/processor.py` | Unused `json` import removed |

## Validation

- Baseline on Python 3.9: 5 tests passed.
- After the upgrade on Python 3.12: 5 of 5 tests pass.
- `flake8 --select E9,F` clean (after fixing two unused-import warnings), `compileall` clean, `sam validate --lint` valid.
- CVE check on numpy 2.2.6 and moto 5.1.22: pass.
- Lifecycle dates used in the plan: Python 3.9 reached end of life on 2025-10-31 and Lambda `python3.9` deprecation was 2025-12-15; Python 3.12 is supported to 2028-10.

## My run vs. the workshop's reference

The reference run expected about 7 files and numpy 1.26.x. Mine also changed 7 files but chose numpy **2.2.6**, so results vary between runs and as AWS updates the transformation.

## Caveat

`validation_summary.md` is written by the same agent that made the changes, so it is a self-check and not independent verification. I confirmed the result myself by checking out the result branch, reviewing `git diff HEAD~1`, and running the tests.

## Lesson

I ran `cat ~/.aws/atx/custom/<SESSION-ID>/...` with the placeholder left in and the command failed. Replace the placeholder with the real session ID.
