# default-project-template

[![CI](https://github.com/zbessinger/default-project-template/actions/workflows/ci.yaml/badge.svg)](https://github.com/zbessinger/default-project-template/actions/workflows/ci.yaml)

A research-flavored Python project template designed to be instantiated by a coding agent.
It ships an ML research skeleton (package, tests, hydra configs, LaTeX paper, Slidev deck,
mkdocs site) with modern tooling (uv, ruff, ty, pytest, pre-commit, GitHub Actions), and an
[AGENTS.md](AGENTS.md) playbook that tells an agent exactly how to rename, prune, and
restructure it for whatever project you're starting — from a hacky prototype to a
publishable research project.

## Creating a new project

1. Click **Use this template** on GitHub (or `gh repo create myproject --template zbessinger/default-project-template`).

1. Open the new repo with Claude Code (or another agent) and say something like:

    > Initialize this project from the template per AGENTS.md. The project is <one-line
    > description or PRD>. Name the package `myproject`.

    The agent follows the playbook in [AGENTS.md](AGENTS.md): rename `mypackage`, prune the
    parts you don't need, adjust dependencies, and verify the baseline is green.

Manual setup works too — the same checklist is written for humans.

## What's inside

|                            |                                                                                                      |
| -------------------------- | ---------------------------------------------------------------------------------------------------- |
| `src/mypackage/`, `tests/` | Python package + pytest suite                                                                        |
| `scripts/`, `configs/`     | hydra-based train/evaluate entrypoints                                                               |
| `data/`, `notebooks/`      | gitignored data dirs, notebooks (outputs stripped by nbstripout)                                     |
| `paper/`                   | ICML-style LaTeX paper skeleton                                                                      |
| `slides/`                  | [Slidev](https://sli.dev) deck + `/slides` Claude Code skill that builds a talk from the repo's work |
| `docs/`                    | mkdocs-material site                                                                                 |
| `.github/workflows/`       | CI (pytest + pre-commit), PyPI trusted publishing on `v*` tags, Pages deploys for docs & slides      |

## Development

```bash
just install       # uv sync --all-extras
just check         # pre-commit: ruff, ty, mdformat, actionlint, shellcheck, ...
just test          # pytest with coverage
just docs-serve    # mkdocs live preview
just slides-dev    # slidev live presenter at localhost:3030
```

## Credits

Based on Isaac Corley's excellent
[research-repo-template](https://github.com/isaaccorley/research-repo-template); the Slidev
setup is adapted from his
[presentation-eoai-symposium-torchgeo-bench](https://github.com/isaaccorley/presentation-eoai-symposium-torchgeo-bench).
