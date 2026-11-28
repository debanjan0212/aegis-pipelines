# The three targets python-ci.yml expects from every Python repository.
.PHONY: install lint test
install:
	pip install -e ".[dev]"
lint:
	ruff check . && ruff format --check .
test:
	python -m pytest -q
