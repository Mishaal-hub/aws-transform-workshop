# Modernizing Code at Scale with AWS Transform custom

I'm a third-year Computer Science student, and I recently completed the AWS Transform custom workshop. It follows one pattern: **Analyze → Transform → Scale → Measure**.

## What is AWS Transform custom?
It uses AI agents to modernize code, such as upgrading runtimes and frameworks. You give the agents clear instructions and validation criteria, and they make the changes and test them. You can use AWS-managed transformations or write your own.

## Module 1: Transform one repository
I ran `AWS/python-version-upgrade` on a Python 3.9 sample Lambda application to move it to Python 3.12. ATX changed 7 files, upgraded numpy to 2.2.6 and moto to 5.1.22, and all 5 unit tests passed on the new version. ATX's validation summary is written by the same agent that made the changes, so I also checked out the result branch, read the diff and ran the tests myself. I also looked at how custom transformation definitions encode your own modernization rules.

## Module 2: Analyze before you change anything
I ran `AWS/comprehensive-codebase-analysis`, which produced **29 Markdown documents** covering architecture, dependencies, security patterns and technical debt.

- **Technical debt:** 16 findings (2 High, 2 Medium, 12 Low), no end-of-life components, no known CVEs.
- **Security:** 8 findings (1 Medium, 7 Low): broad IAM resource, unpinned dependencies, raw error messages returned to callers.
- **Remediation:** a prioritized 16-step plan.

The "High" ratings come from ATX's fixed priority order, which puts runtimes first. They don't mean the code was broken.

## Module 3: Scale it up
I ran the same transformations in parallel with **AWS Batch on Fargate**.

| Repository | Upgrade | Result |
|---|---|---|
| todoapilambda | Python 3.8 → 3.13 | 32/32 tests passed |
| toapilambdanode16 | Node.js 16 → 22 | 17/17 tests passed |
| spring-petclinic | Java 17 → 21 | All validation criteria passed |

## Key takeaways
1. Assess first, then upgrade.
2. Validation is the point.
3. Isolation helps at scale.
4. Read the output, don't just run the command.

## Acknowledgements
Thanks to AWS User Group Trichy, Mr. Mahendran Selvakumar, AWS Student Builder Group – CloudVerse, and J.J. College of Engineering and Technology. Sample repositories: venuvasu/todoapilambda, venuvasu/toapilambdanode16, spring-projects/spring-petclinic.

*Personal learning write-up, not an official AWS publication.*
