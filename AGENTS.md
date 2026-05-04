# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this
repository.

## Repository Purpose

This is a **documentation-only repository** containing Air Liquide Group's **Data & AI Engineering
Standards**. It defines mandatory technical requirements for all data and AI projects, organized as
a checklist for TADA (Technical and Architecture Design Authority) reviews.

No build, test, or lint commands exist — there is no executable code.

## File Organization

- `Data & AI Engineering Standards-v{N}.md` — canonical standards document (latest: v3)
- `Data & AI Engineering Standards-v{N}.docx` — Word export of the same document
- `*.drawio` / `*.drawio.png` — architecture and AI pattern diagrams (edit with draw.io)
- `imgs/media/` — embedded images referenced by the markdown documents

## Standards Structure

The document defines **30 standards** across **6 themes**, each graduated across three project
phases:

| Phase | Code suffix | Purpose | |-------|-------------|---------| | Experiment | A | POC/MVP
feasibility, fail-fast | | MVP | B | First production release | | Scale | C | Multi-region, HA
production |

Standard IDs follow the pattern `AI-GUI-NN{A,B,C}` (e.g., `AI-GUI-01A`).

### Themes

1. **AI & Model Engineering** — Python/SQL, model versioning, orchestration, Gemini/Gemma
   preference, prompt engineering, agents, evaluation
1. **Data Engineering** — centralized storage, lineage, dbt/Airbyte/pyspark/Airflow
1. **Development Practices** — GitLab, conventional commits, GitHub Copilot required, uv for deps,
   PEP 8 + Google docstrings + type hints
1. **Infrastructure & Operations** — AWS (classical ML), GCP (genAI), Alibaba Cloud (China),
   openTofu IaC, OTEL logging
1. **Security** — secrets externalization (GCP Secret Manager / HashiCorp Vault), RBAC, AES-256,
   prompt injection defense
1. **UX & Documentation** — AL design system, Streamlit (POC) / PowerBI+React (prod), chatbot
   self-identification + SSE streaming

## Editing Guidelines

- The `.md` and `.docx` versions should stay in sync — update both when making changes.
- Version the document (increment `v{N}` in the filename) for major revisions.
- Standard IDs must remain stable across versions; retiring a standard should mark it deprecated
  rather than removing it.
- Diagrams are authored in draw.io; commit both the `.drawio` source and the exported `.png`.

## Git Conventions

Per the standards themselves (Theme 3), this repo uses **conventional commits**:

```
feat: add standard AI-GUI-31A for data contracts
fix: correct phase mapping for AI-GUI-12B
docs: update architecture diagram for Scale phase
```

Remote: `https://git.apps.airliquide.com/vincent.juge-sc/my_docs.git`
