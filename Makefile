.PHONY: install check test clean docs-serve docs-build slides-dev slides-export slides-build

install:
	uv sync --all-extras

check:
	uv run pre-commit run --all-files

test:
	uv run pytest --cov=src tests/

docs-serve:
	uv run --group docs mkdocs serve

docs-build:
	uv run --group docs mkdocs build

slides-dev:
	cd slides && npm install && npm run dev

slides-export:
	cd slides && npm install && npm run export

slides-build:
	cd slides && npm install && npm run build

clean:
	rm -rf build/ dist/ *.egg-info .pytest_cache .ruff_cache .coverage htmlcov/ site/
	find . -type d -name __pycache__ -exec rm -rf {} +
