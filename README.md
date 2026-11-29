# aegis-pipelines

The CI and security checks for the Aegis family, written once. Each repository calls these workflows, so a scanner version or a rule is changed here and every repository gets it.

![selftest](https://github.com/debanjan0212/aegis-pipelines/actions/workflows/selftest.yml/badge.svg)

## What is here

| Workflow | What it does |
|---|---|
| `security.yml` | Audits the workflows, scans the full Git history for secrets, and scans dependencies and config. Bandit, pip-audit and CodeQL are switched on by inputs |
| `python-ci.yml` | Runs `make install`, `make lint` and `make test` on each Python version you list |
| `selftest.yml` | Calls the two above on this repository and on `tests/fixture-python`. Other repositories do not call it |

## What the security workflow fails on

| Job | Tool | Fails when |
|---|---|---|
| Workflow security | zizmor | An action is not pinned to a commit, untrusted text is used inside a script, or a job has wider permissions than it needs |
| Secret scan | gitleaks | A secret is found anywhere in the Git history |
| Trivy | Trivy | A high or critical finding that has a fix: a vulnerable dependency, a secret, or a risky Dockerfile, Kubernetes or IaC setting |
| Python | Bandit, pip-audit | A medium or worse finding in the code, or a known vulnerability in a dependency |
| Static analysis | CodeQL | Results go to the repository's Security tab |

## Start here

### 1. Call the security workflow

Put this in `.github/workflows/security.yml` in your repository. Replace the commit SHA with the one from the latest release of this repository. For v0.1.0 that is `ecfdc7449b0ddd1359cda91a57544810aa22d4f9`.

```yaml
name: security

on:
  push:
    branches: [main]
  pull_request:
  schedule:
    - cron: "23 3 * * 1"

permissions:
  contents: read

jobs:
  security:
    permissions:
      contents: read
      security-events: write
    uses: debanjan0212/aegis-pipelines/.github/workflows/security.yml@FULL_COMMIT_SHA # v0.1.0
    with:
      python-paths: src
      python-locks: requirements.lock
      codeql-languages: '["python","actions"]'
```

| Input | Meaning | Default |
|---|---|---|
| `python-paths` | Folders for Bandit, separated by spaces. Empty skips the Python job | empty |
| `python-locks` | Hashed lock files for pip-audit, separated by spaces. Empty audits the project at the repository root | empty |
| `codeql-languages` | A JSON list of CodeQL languages. `[]` skips CodeQL | `[]` |

A repository with no Python leaves all three out and still gets the workflow audit, the secret scan and Trivy.

### 2. Call the Python CI workflow

Your repository needs a `Makefile` with `install`, `lint` and `test` targets. CI then runs the same commands you run on your laptop.

```yaml
name: ci

on:
  push:
    branches: [main]
  pull_request:

permissions:
  contents: read

jobs:
  test:
    uses: debanjan0212/aegis-pipelines/.github/workflows/python-ci.yml@FULL_COMMIT_SHA # v0.1.0
    with:
      python-versions: '["3.11","3.13"]'
```

A job that needs more than this (a database, a browser, sibling repositories) stays in your repository, next to this call.

### 3. Pin by commit

Always call these workflows with a full commit SHA and the version in a comment. A tag can be moved to different code, a commit cannot. Dependabot proposes the update when a new version is released.

## Work on this repository

You need `make`, `pipx` and Python 3.11 or newer. Install [shellcheck](https://github.com/koalaman/shellcheck#installing) as well: with it, `make lint` also checks the shell scripts inside the workflows, the way CI does.

```bash
make check    # lint, scan and test: everything below
make lint     # workflow syntax (actionlint)
make scan     # workflow security (zizmor), without calling GitHub
make test     # the fixture's own lint and tests
```

Every change goes on a branch and reaches `main` by pull request. The pull request runs `selftest`, which calls the reusable workflows for real.

## Not here yet

Each of these is written first in the repository that needs it, so it is tested against real code before it is shared.

| Workflow | Where it is today |
|---|---|
| IaC checks for OpenTofu and Terragrunt | In `aegis-infra`'s own `ci.yml` |
| Node CI | In `aegis-web`'s own `ci.yml` |
| Image build, scan, sign and contents list | Nowhere yet. It arrives with the first service that publishes an image |
| Release | Nowhere yet. It arrives with `aegis-deploy`'s first release |

## Where things are

```text
.github/workflows/security.yml     the reusable security checks
.github/workflows/python-ci.yml    the reusable Python CI
.github/workflows/selftest.yml     calls both on this repository
.github/actionlint.yaml            one exception for GitHub's newer `$/` syntax
tests/fixture-python/              a tiny Python project for the selftest
Makefile                           install, lint, scan, test, check
```

See [`SECURITY.md`](SECURITY.md) for how to report a problem and what is not covered yet.
