# Copilot instructions for this repository

Purpose

- This is a documentation-only repository containing Air Liquide Group's Data & AI Engineering
  Standards.
- Canonical content: `Data & AI Engineering Standards-v3.md` (use the v3 markdown as the source of
  truth).

Build / test / lint

- None: no build, test, or lint commands exist. This repo contains documentation (.md, .docx) and
  draw.io diagrams only.
- "Single test" not applicable.

High-level architecture (big picture)

- Single-purpose standards repo: versioned standards documents (v2/v3) + Word exports and diagrams.
- Diagrams: source files (\*.drawio) with exported PNG counterparts (same basename + .png).
- Media: embedded images under `imgs/media/` referenced by the markdown standards.
- Standards model: 30 standards across 6 themes; each standard has three phase variants suffixed
  A/B/C (Experiment/MVP/Scale).

Key repository conventions (important, not obvious from one file)

- Filenames and versioning: update both `.md` and `.docx` for any standards change; increment the
  `-v{N}` suffix for major revisions.
- Standard IDs: follow pattern `AI-GUI-NN{A,B,C}` and must remain stable. Retire by marking
  deprecated, do not delete IDs.
- Diagrams: commit both the `.drawio` source and the exported `.png` when changing diagrams so
  visuals remain editable and visible in PRs.
- Git conventions: use conventional commits. Examples:
  - `feat: add standard AI-GUI-31A for data contracts`
  - `fix: correct phase mapping for AI-GUI-12B`
  - `docs: update architecture diagram for Scale phase`
- PR guidance: include updated `.md`, `.docx`, `.drawio`, and exported `.png` together; keep images
  under `imgs/media/`.

Files to consult for assistant context

- `CLAUDE.md` — instructions and repository purpose for Claude/OpenCode-style assistants (contains
  the single-source statement "documentation-only").
- `Data & AI Engineering Standards-v3.md` — canonical standards text to review for content edits.

Notes for Copilot sessions

- Treat the repo as docs-only; do not search for build/test scripts or runtime code.
- Propose edits as changes to the markdown and draw.io artifacts; ensure `.docx` and exported images
  stay in sync.
