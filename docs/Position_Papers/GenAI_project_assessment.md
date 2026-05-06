---
title: GenAI Engineering Standards — Project Assessment Checklist
description: Self-assessment checklist for GenAI projects against DIT-GUXXX standards
author: D&IT
date: 2026-05
tags: [DIT, AI, GenAI, Assessment, Checklist]
doc-type: internal
hide:
  - navigation
---

# GenAI Project Assessment Checklist

## How to use this document

Each row is a verifiable checkpoint extracted from the **DIT-GUXXX GenAI Engineering Standards**.

**Phase** indicates when the requirement becomes active: `A` = Experiment, `B` = MVP, `C` = Scale.
Requirements accumulate — a Scale project must satisfy A, B, and C.

**Scope** indicates which project types are concerned:

- `All` — applies to every GenAI project
- `Agent` — applies only if the project includes agentic components
- `RAG` — applies only if the project includes a retrieval-augmented generation pipeline
- `Fine-tuning` — applies only if the project fine-tunes a foundation model

**Status** — to be filled by the project team:

- `✅ Done` — implemented and evidenced
- `🔲 To do` — not yet addressed
- `⚠️ Deferred` — voluntarily deferred; must include justification in the Comment column
- `N/A` — does not apply to this project (e.g., no RAG, no agents); justification required if
  non-obvious

> A `⚠️ Deferred` status is acceptable for early phases but must be resolved before the
> corresponding phase gate (TADA or Go/NoGo).

______________________________________________________________________

## Project information

| Field               | Value                                                      |
| ------------------- | ---------------------------------------------------------- |
| **Project name**    |                                                            |
| **Use case ID**     |                                                            |
| **Current phase**   | Experiment / MVP / Scale                                   |
| **Project type**    | *(check all that apply)* Agent / RAG / Fine-tuning / Other |
| **AI System Owner** |                                                            |
| **Assessment date** |                                                            |
| **Assessor**        |                                                            |

______________________________________________________________________

## AI-GUI-03 — Orchestration & Workflow

| ID    | Checkpoint                                                                                               | Phase | Scope | Status | Comment / Evidence |
| ----- | -------------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 03A-1 | Orchestration framework chosen and justified (ADK, LangGraph, LlamaIndex, or equivalent)                 |   A   |  All  |        |                    |
| 03A-2 | Orchestration pattern documented (Sequential, ReAct, Plan-and-Execute, Multi-agent, etc.)                |   A   |  All  |        |                    |
| 03A-3 | Tool set explicitly whitelisted; no wildcard access                                                      |   A   | Agent |        |                    |
| 03A-4 | Every tool exposes a typed schema (OpenAPI or MCP-compatible)                                            |   A   | Agent |        |                    |
| 03B-1 | Input guardrails: length limits, schema enforcement, prompt injection detection                          |   B   |  All  |        |                    |
| 03B-2 | Output guardrails: content policy and PII filtering before delivery                                      |   B   |  All  |        |                    |
| 03B-3 | Rate limiting per authenticated identity (burst + sustained)                                             |   B   |  All  |        |                    |
| 03B-4 | Domain restriction allowlist enforced; out-of-scope requests rejected with structured error              |   B   |  All  |        |                    |
| 03B-5 | Context window management strategy defined (windowed / summarization / token-trimming)                   |   B   |  All  |        |                    |
| 03B-6 | Critical operation gates: HITL hardcoded for data deletion, financial transactions, privilege escalation |   B   | Agent |        |                    |
| 03B-7 | Session budgets enforced: `max_iterations`, `max_token_usage`, `max_cost`                                |   B   | Agent |        |                    |
| 03B-8 | End-to-end trace emission with session ID correlation                                                    |   B   |  All  |        |                    |
| 03C-1 | OTel observability compatibility verified (see AI-GUI-39)                                                |   C   |  All  |        |                    |
| 03C-2 | Retry logic with exponential back-off and dead-letter queues                                             |   C   |  All  |        |                    |
| 03C-3 | Execution budgets enforced at infrastructure level (per workflow, user, tenant)                          |   C   | Agent |        |                    |
| 03C-4 | Immutable, append-only trace store queryable by session ID, user, workflow type                          |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-04 — Model Origin

| ID    | Checkpoint                                                                         | Phase | Scope | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 04A-1 | Google-first evaluation done; alternatives benchmarked if selected                 |   A   |  All  |        |                    |
| 04A-2 | Confidentiality compliance verified (Google-only for confidential-secret data)     |   A   |  All  |        |                    |
| 04A-3 | All model calls routed through unified access layer (no direct provider API calls) |   A   |  All  |        |                    |
| 04A-4 | EU AI Act pre-screening performed and documented                                   |   A   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-05 — Prompt Engineering

| ID    | Checkpoint                                                                            | Phase | Scope | Status | Comment / Evidence |
| ----- | ------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 05A-1 | System and user prompts separated and logged                                          |   A   |  All  |        |                    |
| 05A-2 | Prompt templating used (Jinja2, LangChain PromptTemplate, etc.); no hardcoded strings |   A   |  All  |        |                    |
| 05A-3 | Structured output schema defined (Pydantic or equivalent) when applicable             |   A   |  All  |        |                    |
| 05B-1 | System prompt versioned in code repository with semantic tags                         |   B   |  All  |        |                    |
| 05B-2 | Memory strategy explicitly chosen and documented (window / summary / long-term)       |   B   |  All  |        |                    |
| 05C-1 | Prompt optimized for token efficiency; semantic caching evaluated                     |   C   |  All  |        |                    |
| 05C-2 | Schema validation at model boundaries (Pydantic); ValidationError on schema mismatch  |   C   |  All  |        |                    |
| 05C-3 | Multimodal input validation (format, size, content moderation)                        |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-06 — GenAI Fine-Tuning *(only if fine-tuning is in scope)*

| ID    | Checkpoint                                                                                      | Phase |    Scope    | Status | Comment / Evidence |
| ----- | ----------------------------------------------------------------------------------------------- | :---: | :---------: | :----: | ------------------ |
| 06A-1 | Fine-tuning justified vs. prompt engineering, few-shot, and RAG alternatives                    |   A   | Fine-tuning |        |                    |
| 06A-2 | Adaptation method chosen and documented (LoRA / QLoRA / instruction tuning / DPO / RLHF)        |   A   | Fine-tuning |        |                    |
| 06A-3 | Catastrophic forgetting assessment done (pre/post benchmark on general capability)              |   A   | Fine-tuning |        |                    |
| 06A-4 | Instruction dataset constructed to quality standards (format, size, bias audit, provenance)     |   A   | Fine-tuning |        |                    |
| 06A-5 | Fine-tuning run logged in experiment tracker (model, adapter, dataset, hyperparameters)         |   A   | Fine-tuning |        |                    |
| 06B-1 | Hyperparameters documented and justified (LR, batch, epochs, LoRA rank/alpha)                   |   B   | Fine-tuning |        |                    |
| 06B-2 | Post-training evaluation: task metrics + regression against base model + human review sample    |   B   | Fine-tuning |        |                    |
| 06B-3 | Staged promotion (Experiment → Staging → Production) with automated quality gates               |   B   | Fine-tuning |        |                    |
| 06B-4 | LoRA adapter and dataset versioned independently in model registry                              |   B   | Fine-tuning |        |                    |
| 06B-5 | Alignment dataset governance (inter-annotator agreement ≥ 0.7, annotation guidelines versioned) |   B   | Fine-tuning |        |                    |
| 06C-1 | Continuous fine-tuning pipeline automated (dataset → training → evaluation → promotion)         |   C   | Fine-tuning |        |                    |
| 06C-2 | Drift monitoring: input distribution, output quality, adapter staleness on base model update    |   C   | Fine-tuning |        |                    |
| 06C-3 | Model lifecycle: shadow deployment, A/B testing, canary rollout with auto-rollback              |   C   | Fine-tuning |        |                    |
| 06C-4 | QLoRA (4-bit) default for models >7B; CO₂ estimated for each training run                       |   C   | Fine-tuning |        |                    |

______________________________________________________________________

## AI-GUI-07 — Agent Runtime *(only if agentic components are in scope)*

| ID    | Checkpoint                                                                                     | Phase | Scope | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 07A-1 | Agent context scoped to minimum required; no implicit context accumulation                     |   A   | Agent |        |                    |
| 07A-2 | Write-capable agents explicitly documented and differentiated from read-only                   |   A   | Agent |        |                    |
| 07A-3 | Multi-agent topology chosen and documented (Single / Supervisor / Handoff / Plan-Execute)      |   A   | Agent |        |                    |
| 07B-1 | Execution harness implemented: run-loop control, tool dispatch, error boundary, OTel emission  |   B   | Agent |        |                    |
| 07B-2 | Agent-to-tool communication via typed OpenAPI or MCP schemas (no untyped calls)                |   B   | Agent |        |                    |
| 07B-3 | Agent-to-agent communication via MCP or A2A protocol (no direct in-process calls)              |   B   | Agent |        |                    |
| 07B-4 | Code execution confined to sandbox (E2B, Modal, or equivalent); no host execution              |   B   | Agent |        |                    |
| 07B-5 | PII detection integrated in agent output pipeline before persistence or forwarding             |   B   | Agent |        |                    |
| 07C-1 | Prompt injection defense at harness boundary: pattern + model-based classifier on tool results |   C   | Agent |        |                    |
| 07C-2 | MCP server catalog maintained (schema, owner, scope, SLA, last-reviewed date)                  |   C   | Agent |        |                    |
| 07C-3 | Failure integrity: typed error on failure, graceful halt, no silent partial completions        |   C   | Agent |        |                    |
| 07C-4 | Escalation to HITL with structured state summary when iteration cap reached without resolution |   C   | Agent |        |                    |

______________________________________________________________________

## AI-GUI-08 — Evaluation

| ID    | Checkpoint                                                                                                | Phase | Scope | Status | Comment / Evidence |
| ----- | --------------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 08A-1 | GenAI-appropriate performance metrics defined (BLEU, ROUGE, faithfulness, answer relevance, etc.)         |   A   |  All  |        |                    |
| 08A-2 | LLM-as-judge methodology documented and validated for bias                                                |   A   |  All  |        |                    |
| 08A-3 | Responsible AI self-assessment completed (bias, misuse, vulnerability, EU AI Act tier)                    |   A   |  All  |        |                    |
| 08B-1 | User feedback mechanism (thumbs up/down, corrections) linked to model and prompt version                  |   B   |  All  |        |                    |
| 08B-2 | RAG evaluation done (RAGAS or DeepEval: context precision, recall, faithfulness, relevance)               |   B   |  RAG  |        |                    |
| 08B-3 | Red teaming session conducted; results documented and remediation tracked                                 |   B   |  All  |        |                    |
| 08C-1 | Continuous evaluation pipeline: auto-triggered on every model/prompt update; regressions block deployment |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-30 — Knowledge Source Readiness *(only if RAG is in scope)*

| ID    | Checkpoint                                                                                            | Phase | Scope | Status | Comment / Evidence |
| ----- | ----------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 30A-1 | All sources qualify: programmatic API access, identified owner, canonical version, language inventory |   A   |  RAG  |        |                    |
| 30A-2 | Metadata baseline assessed per source (populated vs. sparse vs. absent fields, coverage rates)        |   A   |  RAG  |        |                    |
| 30A-3 | Default confidentiality level set (≥ `internal`) and validated by data domain owner                   |   A   |  RAG  |        |                    |
| 30B-1 | Mandatory metadata schema enforced on ingestion (11 fields); missing fields block ingestion           |   B   |  RAG  |        |                    |
| 30B-2 | ACL model defined per source (permission pairs, inheritance model, snapshot at ingestion time)        |   B   |  RAG  |        |                    |
| 30B-3 | ACL sync frequency defined per confidentiality level (restricted ≤ 4h, confidential ≤ 24h)            |   B   |  RAG  |        |                    |
| 30B-4 | Freshness policy defined per document type; staleness detection job scheduled                         |   B   |  RAG  |        |                    |
| 30B-5 | Deduplication: exact (SHA-256) and near-duplicate detection (cosine similarity threshold)             |   B   |  RAG  |        |                    |
| 30C-1 | Central source catalog maintained and queryable by platform and governance teams                      |   C   |  RAG  |        |                    |
| 30C-2 | Ingestion pipeline emits structured metrics to observability backend                                  |   C   |  RAG  |        |                    |
| 30C-3 | Corpus drift detection alerts RAG pipeline owner on significant distribution changes                  |   C   |  RAG  |        |                    |
| 30C-4 | Source offboarding procedure defined and executable (chunk deletion, ACL cleanup, audit log)          |   C   |  RAG  |        |                    |

______________________________________________________________________

## AI-GUI-31 — Knowledge & Retrieval *(only if RAG is in scope)*

| ID    | Checkpoint                                                                                       | Phase | Scope | Status | Comment / Evidence |
| ----- | ------------------------------------------------------------------------------------------------ | :---: | :---: | :----: | ------------------ |
| 31A-1 | RAG chosen as default before fine-tuning; retrieval pipeline versioned independently             |   A   |  RAG  |        |                    |
| 31A-2 | Chunking strategy chosen and documented (method, chunk size, overlap as hyperparameters)         |   A   |  RAG  |        |                    |
| 31A-3 | Embedding model pinned (name + version); re-indexing required on model change                    |   A   |  RAG  |        |                    |
| 31A-4 | Group-approved vector store selected and justified                                               |   A   |  RAG  |        |                    |
| 31B-1 | Hybrid search: dense vector + sparse keyword (BM25) combined                                     |   B   |  RAG  |        |                    |
| 31B-2 | Reranker applied post-retrieval; top-K and top-N values documented and tuned                     |   B   |  RAG  |        |                    |
| 31B-3 | Metadata filtering on ACL fields enabled in vector store                                         |   B   |  RAG  |        |                    |
| 31B-4 | ACL propagation chain designed, implemented, and tested end-to-end                               |   B   |  RAG  |        |                    |
| 31B-5 | Partial access behavior defined (transparent silence or informed silence) and documented in DPIA |   B   |  RAG  |        |                    |
| 31B-6 | Metadata taxonomy stored in version-controlled schema registry; no hardcoded vocabularies        |   B   |  RAG  |        |                    |
| 31C-1 | Retrieval quality monitored: MRR, NDCG, hit rate on golden Q&A set                               |   C   |  RAG  |        |                    |
| 31C-2 | Index versioned and reproducible; incremental updates without full re-indexing                   |   C   |  RAG  |        |                    |
| 31C-3 | Multi-index strategy with intelligent router (if heterogeneous corpus)                           |   C   |  RAG  |        |                    |
| 31C-4 | Retrieval fairness audit conducted periodically; findings reported to data governance            |   C   |  RAG  |        |                    |
| 31C-5 | ACL enforcement consistent across all indexes at router level                                    |   C   |  RAG  |        |                    |

______________________________________________________________________

## AI-GUI-32 — AI Observability & Feedback Loop

| ID    | Checkpoint                                                                                                | Phase | Scope | Status | Comment / Evidence |
| ----- | --------------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 32A-1 | LLM tracing: model, version, prompt tokens, completion tokens, latency, cost per call                     |   A   |  All  |        |                    |
| 32A-2 | Baseline metrics tracked from experiment: TTFT, total latency, token usage, cost per call                 |   A   |  All  |        |                    |
| 32B-1 | User feedback (thumbs up/down, corrections) captured and linked to model/prompt/context versions          |   B   |  All  |        |                    |
| 32B-2 | LLM-specific dashboards: quality scores, hallucination rate, refusal rate, cost trends, cache hit rate    |   B   |  All  |        |                    |
| 32B-3 | Automated alerts: latency SLO breach, token cost spike, refusal rate increase, quality drop               |   B   |  All  |        |                    |
| 32C-1 | Shadow mode and canary rollout supported for new model/prompt versions                                    |   C   |  All  |        |                    |
| 32C-2 | Drift signals trigger retraining ticket or pipeline automatically                                         |   C   |  All  |        |                    |
| 32C-3 | Immutable audit trail retained per compliance requirements (model version, pseudonymized user, timestamp) |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-33 — AI Availability

| ID    | Checkpoint                                                                                  | Phase | Scope | Status | Comment / Evidence |
| ----- | ------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 33A-1 | Provider SLA documented; downtime/throttling impact assessed in risk register               |   A   |  All  |        |                    |
| 33A-2 | Functional availability criteria defined (latency threshold, minimum quality, quota limits) |   A   |  All  |        |                    |
| 33B-1 | Fallback strategy implemented (degraded mode, graceful error, human escalation)             |   B   |  All  |        |                    |
| 33B-2 | Functional drift detection: quality metrics monitored in addition to infrastructure uptime  |   B   |  All  |        |                    |
| 33C-1 | Multi-region / multi-provider redundancy strategy defined for high-criticality workloads    |   C   |  All  |        |                    |
| 33C-2 | Quota exhaustion and cold-start scenarios load-tested; backpressure mechanisms in place     |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-34 — AI Integrity

| ID    | Checkpoint                                                                                  | Phase |    Scope    | Status | Comment / Evidence |
| ----- | ------------------------------------------------------------------------------------------- | :---: | :---------: | :----: | ------------------ |
| 34A-1 | Training / retrieval data provenance documented; corruption/bias/poisoning risks disclosed  |   A   |     All     |        |                    |
| 34A-2 | Model artifacts (weights, adapters) hashed (SHA-256) and stored in model registry           |   A   |     All     |        |                    |
| 34B-1 | Output validation guardrails applied (NeMo Guardrails, Llama Guard, or equivalent)          |   B   |     All     |        |                    |
| 34B-2 | Training and serving environments strictly separated; promoted artifacts immutable          |   B   | Fine-tuning |        |                    |
| 34C-1 | Adversarial robustness testing done (prompt injection, boundary inputs); results documented |   C   |     All     |        |                    |
| 34C-2 | CI/CD verifies artifact hashes at each promotion stage; mismatch blocks deployment          |   C   |     All     |        |                    |

______________________________________________________________________

## AI-GUI-35 — AI Confidentiality

| ID    | Checkpoint                                                                                     | Phase |    Scope    | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------------------- | :---: | :---------: | :----: | ------------------ |
| 35A-1 | No PII/confidential data in training without DPIA; anonymization applied where required        |   A   | Fine-tuning |        |                    |
| 35A-2 | System prompts treated as confidential artifacts; not logged in plain text                     |   A   |     All     |        |                    |
| 35A-3 | Automated document classification pipeline validated (confidence threshold, HITL, audit trail) |   A   |     RAG     |        |                    |
| 35B-1 | ACL enforced at chunk level in RAG architecture (not only application layer)                   |   B   |     RAG     |        |                    |
| 35B-2 | Tenant isolation tested: no cross-tenant context leakage                                       |   B   |     All     |        |                    |
| 35B-3 | Prompt injection defense: input sanitization and injection detection                           |   B   |     All     |        |                    |
| 35B-4 | Confidentiality-aware retrieval tests passed (positive, negative, boundary, cross-tenant)      |   B   |     RAG     |        |                    |
| 35C-1 | Membership inference risk assessment conducted for fine-tuned models                           |   C   | Fine-tuning |        |                    |
| 35C-2 | Output tagged with confidentiality level when derived from restricted data                     |   C   |     RAG     |        |                    |

______________________________________________________________________

## AI-GUI-36 — AI Traceability

| ID    | Checkpoint                                                                                        | Phase | Scope | Status | Comment / Evidence |
| ----- | ------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 36A-1 | Inference context logged: model, prompt hash/version, temperature, token count, timestamp         |   A   |  All  |        |                    |
| 36A-2 | Non-determinism documented in risk assessment; temperature=0 + seed pinned if required            |   A   |  All  |        |                    |
| 36B-1 | Decision audit trail: full context (model, prompt, retrieved docs, output) queryable and retained |   B   |  All  |        |                    |
| 36B-2 | Explainability mechanism for high-risk decisions (CoT trace, LLM-as-judge, SHAP values)           |   B   |  All  |        |                    |
| 36C-1 | Immutable audit log in append-only storage (retention per compliance framework)                   |   C   |  All  |        |                    |
| 36C-2 | DPIA triggered for AI processing involving profiling or automated decision-making                 |   C   |  All  |        |                    |
| 36C-3 | EU AI Act compliance mapping documented (risk tier, controls, conformity assessment if high-risk) |   C   |  All  |        |                    |
| 36C-4 | User contestability log maintained (decision type, model version, human reviewer contact)         |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-29 — User Experience & Documentation

| ID    | Checkpoint                                                                                           | Phase | Scope | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 29A-1 | Interface explicitly discloses AI/non-human nature at session start                                  |   A   |  All  |        |                    |
| 29A-2 | Generated content provides inline citations linked to source documents                               |   A   |  RAG  |        |                    |
| 29A-3 | All sessions authenticated (SSO/JWT); anonymous sessions prohibited                                  |   A   |  All  |        |                    |
| 29B-1 | Streaming responses (SSE or equivalent) for long-running inference                                   |   B   |  All  |        |                    |
| 29B-2 | Chain-of-thought / thinking trace exposed (expandable) for complex reasoning                         |   B   |  All  |        |                    |
| 29B-3 | Uncertainty indicator surfaced when confidence is low                                                |   B   |  All  |        |                    |
| 29C-1 | High-sensitivity alert displayed when response derived from confidential-secret data                 |   C   |  RAG  |        |                    |
| 29C-2 | Structured artifacts (code, documents, plans) presented in dedicated canvas with provenance metadata |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-37 — Cost Management & FinOps

| ID    | Checkpoint                                                                                           | Phase | Scope | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 37A-1 | Cost baseline documented: cost per token, per request (avg + worst-case), projected monthly cost     |   A   |  All  |        |                    |
| 37A-2 | Model tier selected and justified against use case criticality (high / medium / low)                 |   A   |  All  |        |                    |
| 37A-3 | Model routing strategy designed for workflows with tasks of varying complexity                       |   A   |  All  |        |                    |
| 37B-1 | Caching policy implemented: exact cache (prompt hash) + semantic cache (if applicable)               |   B   |  All  |        |                    |
| 37B-2 | Token consumption alerts configured (session budget, daily threshold, per-request baseline spike)    |   B   |  All  |        |                    |
| 37B-3 | Cost attribution tags applied to every model call (app, feature, env, user, model version)           |   B   |  All  |        |                    |
| 37C-1 | Provider-side prompt caching evaluated and enabled where applicable                                  |   C   |  All  |        |                    |
| 37C-2 | Agentic cost controls: hard token budget + steps-per-session KPI tracked                             |   C   | Agent |        |                    |
| 37C-3 | Internal chargeback / showback mechanism operational                                                 |   C   |  All  |        |                    |
| 37C-4 | Quarterly cost optimization review conducted (cache, model downgrades, compression, batch inference) |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-38 — Responsible AI Framework

| ID    | Checkpoint                                                                                         | Phase | Scope | Status | Comment / Evidence |
| ----- | -------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 38A-1 | EU AI Act risk classification documented and signed off (Product Owner + Data Governance)          |   A   |  All  |        |                    |
| 38A-2 | Responsible AI self-assessment completed (bias, misuse, user vulnerability, data lineage ethics)   |   A   |  All  |        |                    |
| 38A-3 | Prohibited use cases explicitly checked and confirmed absent                                       |   A   |  All  |        |                    |
| 38B-1 | Fairness validation: disaggregated metrics per sensitive dimension; gaps documented or mitigated   |   B   |  All  |        |                    |
| 38B-2 | User rights implemented: right to information, right to contest, right to human review             |   B   |  All  |        |                    |
| 38B-3 | AI System Owner and Data Governance contact designated                                             |   B   |  All  |        |                    |
| 38C-1 | Carbon footprint estimated (inference + training); reported in FinOps dashboard                    |   C   |  All  |        |                    |
| 38C-2 | Fairness metrics included in continuous evaluation pipeline; regressions block deployment          |   C   |  All  |        |                    |
| 38C-3 | Yearly Responsible AI review conducted by AI System Owner; submitted to TADA for high-risk systems |   C   |  All  |        |                    |

______________________________________________________________________

## AI-GUI-39 — Observability Platform & OpenTelemetry Stack

| ID    | Checkpoint                                                                                                       | Phase | Scope | Status | Comment / Evidence |
| ----- | ---------------------------------------------------------------------------------------------------------------- | :---: | :---: | :----: | ------------------ |
| 39A-1 | OTel SDK adopted as primary instrumentation (no direct vendor SDK as primary)                                    |   A   |  All  |        |                    |
| 39A-2 | GenAI semantic conventions implemented on all LLM spans (`gen_ai.*` attributes)                                  |   A   |  All  |        |                    |
| 39A-3 | OTel-native AI instrumentation framework chosen (OpenLLMetry / Arize Phoenix / Langfuse)                         |   A   |  All  |        |                    |
| 39A-4 | Local OTel backend configured for experiment-phase trace collection                                              |   A   |  All  |        |                    |
| 39B-1 | OTel Collector deployed as central routing layer; no direct app-to-backend exports in production                 |   B   |  All  |        |                    |
| 39B-2 | Approved observability backend selected and documented (GCP / Grafana / Datadog / Langfuse)                      |   B   |  All  |        |                    |
| 39B-3 | W3C Trace Context propagated across all service boundaries (API → orchestration → tools → model)                 |   B   |  All  |        |                    |
| 39B-4 | Resource attributes present on all signals (service.name, version, environment, ai.usecase.name)                 |   B   |  All  |        |                    |
| 39B-5 | Sampling strategy configured: 100% errors + anomalous latency; configurable rate for nominal traffic             |   B   |  All  |        |                    |
| 39C-1 | GenAI-specific OTel metrics exported (token usage, latency, TTFT, guardrail violations, cache hits, agent steps) |   C   |  All  |        |                    |
| 39C-2 | OTel Collector hardened: memory limits, retry exporters, PII scrubbing processor                                 |   C   |  All  |        |                    |
| 39C-3 | Observability as code: dashboards and alert rules in version control; no ad-hoc UI configuration                 |   C   |  All  |        |                    |
| 39C-4 | Cross-signal correlation: trace ID in logs and metric exemplars; session ID as span attribute                    |   C   |  All  |        |                    |

______________________________________________________________________

## Summary scorecard

*To be completed by the project team at assessment time.*

| Theme                           | Total checkpoints (this phase) | Done | Deferred | N/A | To do |
| ------------------------------- | :----------------------------: | :--: | :------: | :-: | :---: |
| AI-GUI-03 Orchestration         |                                |      |          |     |       |
| AI-GUI-04 Model Origin          |                                |      |          |     |       |
| AI-GUI-05 Prompt Engineering    |                                |      |          |     |       |
| AI-GUI-06 Fine-Tuning           |                                |      |          |     |       |
| AI-GUI-07 Agent Runtime         |                                |      |          |     |       |
| AI-GUI-08 Evaluation            |                                |      |          |     |       |
| AI-GUI-30 Knowledge Source      |                                |      |          |     |       |
| AI-GUI-31 Knowledge & Retrieval |                                |      |          |     |       |
| AI-GUI-32 Observability         |                                |      |          |     |       |
| AI-GUI-33 Availability          |                                |      |          |     |       |
| AI-GUI-34 Integrity             |                                |      |          |     |       |
| AI-GUI-35 Confidentiality       |                                |      |          |     |       |
| AI-GUI-36 Traceability          |                                |      |          |     |       |
| AI-GUI-29 UX & Documentation    |                                |      |          |     |       |
| AI-GUI-37 FinOps                |                                |      |          |     |       |
| AI-GUI-38 Responsible AI        |                                |      |          |     |       |
| AI-GUI-39 OTel Platform         |                                |      |          |     |       |
| **Total**                       |                                |      |          |     |       |

______________________________________________________________________

*This checklist is derived from DIT-GUXXX GenAI Engineering Standards. Any `⚠️ Deferred` item at a
phase gate must include a written justification and a committed resolution date.*
