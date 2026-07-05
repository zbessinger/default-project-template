# AGENTS.md

This repository is a **template**, not a project. It is a research-flavored Python project
skeleton meant to be instantiated into real projects — often by a coding agent (Claude Code,
Codex, etc.) pointed at it together with a PRD or a short description of what to build.

If you are an agent asked to "create a new project from this template", follow this playbook.

## Layout

| Path                           | Purpose                                                 | Prunable?                |
| ------------------------------ | ------------------------------------------------------- | ------------------------ |
| `src/mypackage/`               | Python package (placeholder name)                       | rename, never remove     |
| `tests/`                       | pytest suite                                            | never remove             |
| `scripts/`                     | hydra-based train/evaluate entrypoints                  | non-ML projects          |
| `configs/`                     | hydra config files                                      | non-ML projects          |
| `data/raw/`, `data/processed/` | datasets (gitignored, only `.gitkeep` committed)        | non-data projects        |
| `notebooks/`                   | exploration notebooks (nbstripout strips outputs)       | optional                 |
| `paper/`                       | ICML-style LaTeX paper skeleton                         | non-publication projects |
| `slides/`                      | Slidev deck (`slides.md`), see `.claude/skills/slides/` | no talk planned          |
| `docs/` + `mkdocs.yml`         | mkdocs-material docs site                               | no docs site needed      |
| `.github/workflows/`           | CI, PyPI release, docs deploy, slides deploy            | see pruning guide        |
| `CITATION.cff`                 | GitHub "Cite this repository" metadata                  | non-research projects    |

## Stack and conventions

- **Python >=3.13**, everything through [uv](https://docs.astral.sh/uv/): `uv run`, `uv add`, `uv sync`.
- **Lint/format**: ruff (line length 100). **Types**: ty. **Tests**: pytest + pytest-cov.
- **Commits**: conventional commits, enforced by commitizen via pre-commit.
- **Secrets**: copy `.env.example` to `.env` (gitignored). Never hardcode API keys.

```bash
just install   # uv sync --all-extras
just check     # pre-commit run --all-files (ruff, ty, mdformat, actionlint, ...)
just test      # pytest --cov=src tests/
```

Recipes live in the root `justfile` ([just](https://just.systems)); `just --list` shows all,
including docs (`docs-serve`, `docs-build`) and slides (`slides-dev`, `slides-export`,
`slides-build`).

## Initializing a new project

Do these steps in order, then verify with `just install && just check && just test`.

1. **Rename the package.** Replace `mypackage` with the new package name (snake_case) in:
    - `pyproject.toml`: `name`, `tool.ruff.lint.isort.known-first-party`
    - `src/mypackage/` directory name and its `__init__.py` docstring
    - `tests/test_example.py` import
    - `configs/train.yaml` (`wandb.project`)
1. **Update metadata.** `pyproject.toml` `description`; `README.md` title, description, and badge
    URLs; `CITATION.cff` title/abstract; `mkdocs.yml` `site_name` and repo URLs.
1. **Prune** what the project doesn't need (guide below).
1. **Adjust dependencies.** The template ships an ML research stack (torch, lightning, timm,
    torchvision, torchmetrics, wandb, hydra-core, omegaconf, numpy, rich). Remove what the PRD
    doesn't need with `uv remove`, add what it does with `uv add`. Then `uv lock`.
1. **Baseline check.** `uv sync --all-extras && uv run pre-commit install && just check && just test`.
1. **Rewrite the docs.** Replace README content with the real project's; replace this file's
    template sections with project-specific agent guidance (keep the Stack/conventions section).

## Pruning guide

Always keep: `.github/workflows/ci.yaml`, `.pre-commit-config.yaml`, `Makefile`, `src/`,
`tests/`, `pyproject.toml` tooling config, `.env.example`.

| Project type          | Remove                                                                                |
| --------------------- | ------------------------------------------------------------------------------------- |
| Not ML / no training  | `configs/`, `scripts/train.py`, `scripts/evaluate.py`, ML deps, `data/`, `notebooks/` |
| Not for publication   | `paper/`, `CITATION.cff`                                                              |
| Not published to PyPI | `.github/workflows/release.yml`                                                       |
| No docs site          | `docs/`, `mkdocs.yml`, `.github/workflows/docs.yml`, `docs` dependency group          |
| No talk planned       | `slides/`, `.github/workflows/slides.yml`, `.claude/skills/slides/`                   |

When pruning `tests/conftest.py`, drop the torch/numpy seeding fixtures if those deps are removed.

## Working from a PRD

1. Read the PRD fully before touching anything.
1. Decide the target structure (what to keep, prune, rename, add) and state it briefly.
1. Do the rename + prune in one pass, then dependency changes, then scaffold new modules.
1. Keep the tooling conventions (uv, ruff, ty, pytest, pre-commit) untouched unless the PRD
    explicitly says otherwise.

## Slides workflow

`slides/` is a [Slidev](https://sli.dev) deck: `slides.md` + `style.css` + `package.json`
(`npm run dev` for a live presenter at localhost:3030, `export` for PDF, `build` for a static
site). `.github/workflows/slides.yml` deploys it to GitHub Pages on pushes touching `slides/**`.

To create a deck **from the project's work**, follow `.claude/skills/slides/SKILL.md`
(exposed as `/slides` in Claude Code). Short version for other agents: read the repo
(README, paper, results, git log) → interview the presenter about audience, venue, duration,
and key message → propose a slide-by-slide outline for approval → write `slides.md` reusing
the repo's figures and code → iterate with `npm run dev` running.

## Paper

`paper/` is an ICML-style LaTeX skeleton. Requires TeX Live; `cd paper && just build`
produces `main.pdf` via latexmk. See `paper/justfile` for install/check/watch recipes.

## CI

GitHub Actions runs tests + coverage and pre-commit on push/PR to `main` (`ci.yaml`).
`release.yml` publishes to PyPI on `v*` tags via trusted publishing — inert until a trusted
publisher is configured for the repo on pypi.org. Docs and slides Pages deploys are
`workflow_dispatch`-only: enable GitHub Pages (source: GitHub Actions) and trigger them
manually, or add push triggers (path-filtered to `docs/**` / `slides/**`) in projects that
want auto-deploy.

## Credits

Based on [isaaccorley/research-repo-template](https://github.com/isaaccorley/research-repo-template);
slides setup adapted from
[isaaccorley/presentation-eoai-symposium-torchgeo-bench](https://github.com/isaaccorley/presentation-eoai-symposium-torchgeo-bench).
