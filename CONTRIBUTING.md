# Contributing

1. Start a branch from `main`: `feature/<name>` for new work, `fix/<name>` for a fix.
2. Run `make check` before every push.
3. Open a pull request into `main`. Nobody pushes straight to `main`.
4. The `selftest` checks must be green before the merge.

Rules for a change here:

- Pin every action to a full commit SHA, with the version in a comment after it.
- Do not put `${{ ... }}` inside a `run:` script. Pass the value through `env:` and use the shell variable.
- Give a job only the permissions it needs.
- A new reusable workflow comes with a call to it in `selftest.yml`, so it is proven before anyone depends on it.

After a merge that other repositories should pick up, tag `main` with the next version (`v0.2.0`) and add the entry to `CHANGELOG.md`.
