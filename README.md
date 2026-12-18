# AWS Transform custom Workshop: Analyze → Transform → Scale → Measure

Hands-on recap of the **AWS Transform custom** workshop (AWS Workshop Studio, organised by AWS User Group Trichy, December 2026). I used AI-agent-driven transformations to analyze a codebase, then upgraded three repositories in parallel with **AWS Batch on Fargate**.

![cover](assets/creative_cover.png)

## What I did

| Module | Activity | Outcome |
|---|---|---|
| 1. Transform | Ran `AWS/python-version-upgrade` (3.9 → 3.12) on a sample Lambda app | 7 files changed, numpy 1.21.6 → 2.2.6, moto 3.1.19 → 5.1.22, 5/5 tests pass on 3.12 |
| 2. Analyze | Ran `AWS/comprehensive-codebase-analysis` on the upgraded app | 29 Markdown reports, 16 tech-debt findings (2 High, 2 Medium, 12 Low), 8 security findings (1 Medium, 7 Low), no EOL components, no known CVEs |
| 3. Scale (assess) | Bulk analysis of 2 repositories via one API call | 2 of 2 jobs succeeded |
| 3. Scale (upgrade) | Targeted upgrades of 3 repositories in parallel | 3 of 3 jobs succeeded |

### Batch upgrade results

| Repository | Upgrade | Validation |
|---|---|---|
| todoapilambda | Python 3.8 → 3.13 | 32/32 tests passed, no assertions changed |
| toapilambdanode16 | Node.js 16 → 22 | 17/17 tests passed, 0 npm vulnerabilities, 0 lint errors |
| spring-petclinic | Java 17 → 21 | Status PASS, no unmet criteria |

## Key takeaways

1. **Assess first, then upgrade.** Each repo ran only the transformation it needed.
2. **Validation is the point.** An upgrade only counts if the tests pass.
3. **Isolation helps at scale.** One failing job does not block the others.
4. **Read the output.** A placeholder batch ID gave me a "Batch not found" error. Always copy the real ID.

## Repository contents

- `ARTICLE.md`: the full write-up
- `docs/module1-managed-upgrade.md`: the managed Python upgrade, flags and changes
- `docs/module2-analysis-findings.md`: detailed analysis results, reference vs. my run
- `docs/module3-batch-run-log.md`: batch timings, validation details and lessons
- `commands/`: the batch commands I ran (endpoint left as a variable)
- `assets/`: cover image

## Reproducing this

You need your own AWS account with the scaled-execution-containers factory deployed from
[aws-samples/aws-transform-custom-samples](https://github.com/aws-samples/aws-transform-custom-samples/tree/main/scaled-execution-containers).
Batch runs use agent-minutes and cost money (the workshop estimates roughly $7 for the assessment and about $2.55 for the upgrades), so check the [AWS Transform pricing page](https://aws.amazon.com/transform/pricing/) first.

## Note

The workshop ran in a temporary AWS event account that was deleted afterwards, so raw outputs were not preserved. The results above are the ones I recorded from my terminal during the session.

## Credits

Thanks to AWS User Group Trichy, Mr. Mahendran Selvakumar, AWS Student Builder Group – CloudVerse, and J.J. College of Engineering and Technology. Sample repositories used: `venuvasu/todoapilambda`, `venuvasu/toapilambdanode16`, and `spring-projects/spring-petclinic`.

This is a personal learning project and is not an official AWS publication.