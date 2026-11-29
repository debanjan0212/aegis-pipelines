# Security

## Report a problem

Use "Report a vulnerability" on this repository's Security tab. That opens a private report that only the maintainer can see. Please do not open a public issue for a security problem.

## Why this repository matters

Every repository in the family runs these workflows, so a bad change here reaches all of them. That is why:

- every action is pinned to a full commit SHA, and zizmor fails the build if one is not
- scanners that are downloaded are checked against a published checksum or pinned to an exact version
- no job has more than read access, except the two that publish results to the Security tab
- no workflow here uses a stored secret. The only token is the read-only one GitHub gives each job
- no workflow runs on `pull_request_target`
- Dependabot waits seven days before proposing a new action release
- `CODEOWNERS` sends every change to the owner

## What is checked

On every pull request, on every push to `main` and once a week, `selftest` runs the reusable workflows on this repository: zizmor, gitleaks over the full history, Trivy, Bandit, pip-audit, CodeQL and actionlint.

## What is not covered yet

- The scanner versions written inside the workflows (zizmor, gitleaks, Trivy, Bandit, pip-audit) are updated by hand. Dependabot only updates the pinned actions.
- The selftest proves each check passes on clean code. It does not plant a bad file to prove each scanner fails on one.
- Branch protection on `main` is set in the repository settings by the owner. It is not applied from code yet.
