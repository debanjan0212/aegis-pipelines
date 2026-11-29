# Changelog

## 0.1.0 (29 November 2026)

- `security.yml`: zizmor on the workflows, gitleaks on the full history, Trivy on dependencies, secrets and config, with Bandit, pip-audit and CodeQL switched on by inputs
- `python-ci.yml`: `make install`, `make lint` and `make test` on each listed Python version
- `selftest.yml`: calls both on this repository and on `tests/fixture-python`
