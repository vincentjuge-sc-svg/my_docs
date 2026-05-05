# Contributing

This repository contains the Air Liquide **Data & AI Engineering Standards** documents. It is
documentation-only — there is no application code to build or test.

## Setup

Requires Python ≥ 3.12 and [uv](https://docs.astral.sh/uv/).

```bash
git clone https://git.apps.airliquide.com/vincent.juge-sc/my_docs.git
cd my_docs
make setup              # creates .venv and installs all deps
pre-commit install      # installs the mdformat pre-commit hook
```

## Editing standards

Documents live in `docs/`. The canonical source is the `.md` file; the `.docx` export should be kept
in sync after each significant change.

### Standard IDs

Each standard has a stable ID of the form `AI-GUI-NN{A,B,C}` (e.g. `AI-GUI-07B`). The trailing
letter maps to the project phase:

| Letter | Phase | | ------ | ---------- | | A | Experiment | | B | MVP | | C | Scale |

**IDs must never be renumbered.** Retiring a standard means marking it `*(deprecated)*`, not
deleting it.

### Adding or modifying a standard

1. Edit the relevant `.md` file under `docs/`.
1. Place the new standard in the correct theme and phase section.
1. Assign the next available `AI-GUI-NN` number (check the existing document for the highest current
   number).
1. Update the `.docx` export if the change is substantial.

### Diagrams

Architecture diagrams are authored in [draw.io](https://app.diagrams.net/). Commit both the
`.drawio` source file and the exported `.png` so the image renders directly in the markdown.

## Formatting

Markdown files are formatted with [mdformat](https://mdformat.readthedocs.io/). The pre-commit hook
runs it automatically on every commit. To run it manually:

```bash
uv run mdformat docs/          # format all markdown files under docs/
uv run mdformat --check docs/  # check only, no writes
mdformat ./docs/Position_Papers/DIT_GUXXX_GenAI_Engineering.md #once mdformat is install with uv tool install mdformat
```

The `mdformat-frontmatter` plugin is enabled so YAML frontmatter (`---` block) is left untouched.

## Commit conventions

This repository follows [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add standard AI-GUI-31A for data contracts
fix: correct phase mapping for AI-GUI-12B
docs: update architecture diagram for Scale phase
chore: bump mdformat to 0.7.22
```

Common types for a documentation repo:

| Type | When to use | | ------- | ---------------------------------------------------- | | `feat` |
New standard or new section | | `fix` | Correction to an existing standard | | `docs` | Prose,
diagrams, or structural changes | | `chore` | Tooling, deps, CI — no content change |

## Preview

The documentation site is built with [Zensical](https://zensical.com/):

```bash
make run     # serves the site locally at http://localhost:8000
make build   # builds a static export into site/
```
