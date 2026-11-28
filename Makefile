# The same targets as every repository in the family. Needs make, pipx and Python.
.PHONY: install lint scan test check

install:  ## nothing to install: actionlint and zizmor run through pipx
	@pipx --version >/dev/null

lint:     ## workflow syntax
	pipx run --spec actionlint-py==1.7.12.25 actionlint

scan:     ## workflow security, without calling GitHub. Keep the version in step with security.yml
	pipx run --spec zizmor==1.33.1 zizmor --offline --no-progress .

test:     ## the fixture's own lint and tests
	$(MAKE) -C tests/fixture-python install lint test

check: lint scan test  ## everything. Do this before every push
