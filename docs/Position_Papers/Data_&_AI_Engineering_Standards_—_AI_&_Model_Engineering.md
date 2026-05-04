---
title: DIT-GUXXX - Data & AI Engineering Standards — AI & Model Engineering
description: AI & Model Engineering Standards for ML and Generative AI projects
author: D&IT
date: 2026-04
tags: [DIT, AI, ML, GenAI, Engineering, Standards]
level: 1
audience: [DIT]
doc-type: internal
---

# DIT-GUXXX - Data & AI Engineering Standards — AI & Model Engineering

---

## Perimeter

With the acceleration of our digital transformation, establishing robust **AI & Model Engineering standards** is essential to ensure long-term maintainability and foster reuse across the Group. This document covers standards specific to Machine Learning (ML) and Generative AI (genAI) projects[^1]: model engineering, data pipelines, and AI-specific user experience requirements. These principles are mandatory for all AI developments on our platforms, including but not limited to projects run on the Unified Data Platform (UDP) and Generative AI (genAI) Platform.

This document can be typically used for:

- Listing technical tasks to accomplish, and thus estimating cost of development
- Checking a project has fulfilled all the AI-specific technical requirements in [preparation of a Technical and Architecture Design Authority (TADA)](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_VFSNKA11UjWHFGO1vn/VersionId_HEAD)
- Sharing our best practices as part of the onboarding of a new AI team member
- Converging our technical stack to our platforms standards

> For general software development best practices (code versioning, infrastructure, security, UX), refer to the companion document: [**Data & AI Engineering Standards — Development Best Practices**](./Data_&_AI_Engineering_Standards_—_Development_Best_Practices.md).

## Platform capabilities

According to principle [DIT-GP03-2](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UzDHJuk2fe3x3Dwf4u/VersionId_HEAD), we attach to each standard the relevant platform capability enabled to ensure modularity and reusability. A capability is a building block of the technical solution. They are categorized as follow:

<div style="text-align: center;">

<img height="1000" src="./schemas/data_ai_architecture_1.drawio.png" alt="overview"/>

</div>

*Figure: capabilities of the Data & AI Platform*

- **Predictive Machine Learning (ML):** capabilities strongly relying on the data platform stack especially for accessing the data. We decouple experimentation from product creation (e.g. AI Labs/ML XP vs CI/CD), which provide reusable modules to ensure the best level of security and to reduce the time to market.
- **genAI:** capabilities split between workplace empowered tools (e.g. self-service agents such as Gemini chatbot or notebookLM) and self-managed genAI products (e.g. Buying or ALign chatbots).
- **Cross capabilities:** capabilities required by both classical ML and genAI applications. Best practices encountered in software and data such as Software Development LifeCycle (SDLC) and Continuous Integration Continuous Deployment (CI/CD) are extended to traditional and generative AI applications.



## Project lifecycle

We will distinguish standards depending on the development phase. As a reminder, we describe below the 3 phases an AI project goes through with Go/NoGo gate:

<img src="./images/image3.png" alt="overview" height="400">

**Experiment**
- **Purpose:** estimate value vs feasibility; fail fast with lean team
- **Desired outcome:**
  - Model performance assessed on a validated data sample
  - Run in a sandbox, not integrated to production systems
  - Access to demo/beta tester
  - Documentation of setup, used data assets and code to reproduce the experiment

**MVP**
- **Purpose:** 1st release in production with distinct teams for build and maintenance
- **Desired outcome:**
  - Commitment to reach a performance metric (e.g. accuracy)
  - Data sources are integrated into our ingestion pipeline
  - Application is accessible to some pilot business users
  - Security has been validated
  - Documentation includes the operating manual
  - Basic monitoring (model and app)
  - Distinct dev vs prod environments deployed with DevOps best practices

**Scale**
- **Purpose:** deployment at scale; roll out countries with distinct teams for build, deploy, and maintenance
- **Desired outcome:**
  - High availability
  - Disaster recovery
  - Full DevOps/MLOps automation

## Standards

The standards outlined below are an application of core principles found in the [bluebook principles](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%7B%22column%22:%22V3kjvlGsiyk0q1L48w%22,%22value%22:%5B%22V3kj6hx5Wz72UAlBSa%22%5D,%22operator%22:%22IN%22%7D%5D&searchInAttachments=true), and in particular in [DIT-GT06](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_UyGd7cE6xNaDerZoy2/VersionId_HEAD) and the [AI charter](https://drive.google.com/file/d/1chi3R5aphGFIuQ2GDCT_3eVlIf4FU3s3/view). We remind below those which will most influence the present standards:

- Assessing and controlling the potential risks associated with AI systems
- Ensuring the reliability and resilience of AI systems
- Safeguarding stakeholder\'s personal data
- Facilitating the development of explainable and transparent AI systems
- Deploying sustainable AI systems

Standards are organized into themes > topics (e.g. Model Engineering > Programming Language). We provide them for each topic at each phase. They must be understood as minimal requirements. For ease of reference, we associate to each principle = (topic × phase) a unique identifier **AI-GUI-NN{A,B,C}**, the last letter indicating whether the principle applies to the **A:** experiment, **B:** MVP or **C:** scale phase. The subsequent phase inherits and overrides (whenever applicable) the specifications of the previous stage. To each topic we attach the enabled capability listed in Section [Platform Capabilities](#platform-capabilities).

The two diagrams below represent the GenAI pattern map and the end-to-end Data & AI platform architecture that these standards are designed to cover:

![GenAI Patterns Map](./schemas/ai_app_patterns_map_1.drawio.png)


Air Liquide data practitioners who need to work with Air Liquide data must do so using Group-approved tooling. Whenever such tooling exists, we mention it explicitly.

---

### AI & Model Engineering

#### Programming Language
*Capabilities: code/package repository*

| Phase | ID                        | Requirements |
|---|---------------------------|---|
| **Experiment** | <nobr>`AI-GUI-01A`</nobr> | **Python and SQL:** Python is the mandatory language for all new AI and Machine Learning projects.<br>• All new developments must use the latest major version of Python.<br>• The use of R or Julia is discouraged for new projects to avoid fragmentation of skills and support.<br><br>SQL remains an authorized processing language for data preparation and retrieval tasks. |
| **Scale** | `AI-GUI-01C`              | **Upgrade to latest version:** Teams must commit to migrating to the latest stable minor version regularly to leverage critical security patches and performance optimizations. |

---

#### Model Versioning
*Capabilities: model versioning, model repository*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | <nobr>`AI-GUI-02A` | **Reproducibility:** Any results must be exactly reproducible[^2]. This translates in versioning models to the highest degree such as hyperparameters (e.g., maximum depth of random forest tree, learning rate, etc.), or exact model version (e.g. claude-sonnet-4-6@20251030), temperature.<br><br>For ease of reuse, we recommend saving intermediate steps such as checkpoints and weights of trained models. |
| **MVP** | `AI-GUI-02B` | **Semantic versioning:** Production models used for inference must follow semantic versioning and be stored in a dedicated **model registry** (e.g. MLflow Model Registry, AWS SageMaker Model Registry, or GCP Vertex AI Model Registry) — distinct from generic artifact registries — to enable lineage tracking, stage promotion (Staging → Production), and rollback. |
| **Scale** | `AI-GUI-02C` | **Automated versioning:** Versioning must be managed via an automated CI/CD pipeline to ensure full reproducibility and the ability to revert to previous versions at any time.<br><br>Avoid using "auto-update" or "latest" model aliases in production — relying on these can lead to silent, unpredicted changes in behavior.<br><br>All parameters and hyperparameters used during model generation must be included in the metadata.<br><br>**Inference-time versioning:** The serving layer (API endpoint, batch job) must record the exact model version used for each prediction to ensure full auditability. |

---

#### Orchestration Framework[^3]
*Capabilities: agent management, guardrails, training inference pipeline, orchestration*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-03A` | **Standard framework:** Rely on an established orchestration framework suited to the use case type:<br>• Classical ML pipelines: scikit-learn pipelines, Kedro, Metaflow<br>• GenAI / agentic workflows: ADK (Agent Development Kit), LangGraph, LlamaIndex<br>• The choice must be justified; avoid custom orchestration logic that reinvents existing primitives.<br><br>**Orchestration patterns:** Select the appropriate control-flow pattern for your use case:<br>• **Sequential chain:** linear step execution, suited for deterministic pipelines<br>• **Conditional routing:** branch logic based on model output or metadata (e.g., router → specialized sub-agent)<br>• **State machine:** explicit states and transitions, suited for multi-turn interactions with memory<br>• **Multi-agent:** coordinated ensemble of specialized agents (see AI-GUI-07) |
| **MVP** | `AI-GUI-03B` | **Basic guardrails:** Guardrails are set up to prevent misuse of the application. At minimum: input length limits, output content filtering, and rate limiting per identity.<br><br>**Context window management:** Implement an explicit strategy to prevent context overflow:<br>• Chat memory: windowed (last N turns), summarization-based, or token-trimming<br>• For long documents: chunk-and-retrieve rather than loading full content in context |
| **Scale** | `AI-GUI-03C` | **Compatibility with observability:** Framework must be natively compatible with or instrumented for:<br>• Experiment tracking tool<br>• Observability / tracing tool (see AI-GUI-32)<br>• Guardrails enforcement<br>• Human-in-the-loop (HITL) integration<br><br>**Failure handling:** Orchestration must implement retry logic with exponential back-off, dead-letter queues for unrecoverable failures, and structured error propagation between steps. |

---

#### Model Origin
*Capabilities: LLM model garden, genAI XP, responsible AI*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-04A` | **Google first:** You should first assess Google models (Gemini, Gemma) from Vertex AI as a baseline. Alternative models (e.g., Anthropic, Qwen, Mistral) may only be considered if a performance benchmark demonstrates a significant advantage in accuracy, latency, or cost that cannot be met by the baseline models. Any model must be accessed through Vertex AI Model Garden. Models that are known for generating content out of our code of conduct must be avoided.<br><br>**Compliance with confidentiality level:** When manipulating confidential secret data, only the Google models are authorized.<br><br>**Model access layer:** Never call model provider APIs directly from application code. All model calls must be routed through a unified access layer (e.g., Portkey, LiteLLM, or Vertex AI) to ensure consistent logging, rate limiting, and provider fallback. |

---

#### Prompt Engineering
*Capabilities: LLM, model versioning*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-05A` | **System vs user prompt:** System and user prompts must be separated and logged. Adhere to model provider best practices for optimal performance. System prompts must comply with [[BlueBook writing guidelines]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UjDXFhWwFM8xXfp5Hm/VersionId_HEAD) and the [[group code of conduct]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UmiblU11y3m4PYetpF/VersionId_HEAD).<br><br>**Prompt templating:** Prompts must use a templating mechanism (e.g., Jinja2, LangChain PromptTemplate) to separate static instructions from dynamic variables. Hardcoded prompt strings concatenated at runtime are prohibited in production code.<br><br>**Structured output:** When the application requires a structured response (e.g., JSON, table), enforce output format explicitly:<br>• Prefer native model features (JSON mode, response schema) over post-hoc parsing when available.<br>• Define the expected schema using a typed contract (e.g., Pydantic model) that is shared between the prompt definition and the downstream consumer. |
| **MVP** | `AI-GUI-05B` | **Versioned system prompt:** System prompts must be treated as a first-class model artifact: stored in the code repository, versioned with semantic tags, and any change logged with its rationale. Prompt management tooling (e.g., LangSmith, PromptLayer, or equivalent) is recommended.<br><br>**Memory strategy:** The conversation memory architecture must be explicitly chosen and documented:<br>• **Window memory:** retain last N turns — simple, bounded, suitable for short sessions<br>• **Summary memory:** compress history via an LLM call — suitable for long sessions requiring continuity<br>• **Long-term memory:** persist key facts across sessions in a structured store — required when personalization or context carry-over is a product requirement |
| **Scale** | `AI-GUI-05C` | **Prompt Optimization:** Prompts must be optimized to reduce costs by limiting the number of input/output tokens. For multi-turn interactions, you should compress and/or limit the conversation history whenever possible. Implement **semantic caching** (e.g., GPTCache, Redis with vector similarity) to avoid redundant model calls for semantically equivalent queries.<br><br>**Validation at Boundaries:** Data entering or leaving the model must be validated against a Pydantic schema at runtime. If a model returns an extra field not in the schema, the system must trigger a `ValidationError` rather than attempting to process it. Tool call arguments must be schema-validated before execution.<br><br>**Multimodal inputs:** When handling non-text inputs (images, audio, documents), implement format validation, size limits, and content moderation before passing to the model. |

---

#### Training & Finetuning
*Capabilities: training inference pipeline, data versioning, model monitoring*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-06A` | **Version-Controlled Lineage:** Each training and configuration step must be recorded and reproducible, analogous to model versioning. All datasets, hyperparameters, and environmental seeds (e.g., train-test splits) must be version-controlled.<br><br>**Bias and Limitation Disclosure:** Any hypotheses and/or limitations regarding the training set, such as potential biases or missing data, must be explicitly identified and documented.<br><br>**Experiment Tracking:** Every training or fine-tuning run must be logged using an experiment tracking framework (e.g., MLflow, Weights & Biases, Vertex AI Experiments) to record hyperparameters, code versions, and results. Runs must be reproducible from logged metadata alone.<br><br>**Capacity & Resource:** Project teams must provide technical specifications for production environments, including estimates for data volumetry, training duration, and resource consumption (execution time, RAM, and storage). Hardware requirements must be justified based on these estimates. The same applies to the inference phase. |
| **MVP** | `AI-GUI-06B` | **Workflow Recoverability:** Training workflows must be tracked, with regular checkpoints implemented for long-running processes to ensure recoverability.<br><br>**Feature store:** Recurrent features must be documented with clear ownership and lineage, and added to the core data model by the data domain manager if required.<br><br>**Staged model promotion:** Trained models must go through a formal promotion pipeline — Experiment → Staging → Production — with automated quality gates (performance thresholds, bias checks) at each transition before serving in production. |
| **Scale** | `AI-GUI-06C` | **Drift & Accuracy Monitoring:** Systems must implement continuous evaluation loops to detect "Model Drift" or "Data Drift" post-deployment. Accuracy metrics must be tracked against a baseline to trigger retraining or human intervention when performance decays.<br><br>**Validation Relevance Review:** Testing and training sets must undergo periodic reviews to ensure they remain representative of current user behavior and evolving data profiles.<br><br>**Efficiency Mandate:** Teams must evaluate and implement optimization techniques such as quantization, pruning, or model distillation.<br><br>**Model lifecycle management:** Production models must support shadow deployment (new model receives traffic in read-only mode), A/B testing (controlled traffic split with statistical significance tracking), and canary rollout (gradual rollout with automated rollback on degradation). |

---

#### Agents
*Capabilities: agent management*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-07A` | **Contextual Scoping:** Agents must be provided with the minimum data context required for the immediate task to mitigate "lost-in-the-middle" reasoning errors and prevent unauthorized data exposure.<br><br>**Tool-set Restraint:** Available tools must be explicitly whitelisted and restricted to the functional minimum required for the use case. Each tool must expose a typed schema (OpenAPI or MCP-compatible) — untyped or free-form tool signatures are prohibited.<br><br>**Capability Transparency:** Systems must explicitly document and log when an agent possesses "Write" permissions or the ability to execute environment-altering commands (e.g., CLI, API mutations).<br><br>**Multi-agent pattern selection:** Choose and document the coordination pattern suited to your use case:<br>• **Single agent:** one model handles the full task — suited for simple, bounded use cases<br>• **Supervisor:** an orchestrator agent delegates to specialized sub-agents and consolidates results<br>• **Handoff:** an agent transfers control to another agent when its scope is exceeded (e.g., escalation to human or domain expert agent)<br>• **Plan & Execute:** a planner agent generates a structured task list; executor agents run each step |
| **MVP** | `AI-GUI-07B` | **Deterministic Circuit Breakers:** Mission-critical operations (e.g., data deletion, significant financial transactions) must bypass agentic "judgment" and trigger a hardcoded human-in-the-loop (HITL) authorization requirement.<br><br>**Interoperability Standards:** Agent-to-tool and agent-to-agent communication must utilize standardized, schema-driven interfaces (e.g., Model Context Protocol (MCP), OpenAPI, or Agent-to-Agent (A2A) protocol) to ensure modularity, discoverability, and ease of audit.<br><br>**Code execution sandboxing:** When agents are permitted to execute code (e.g., Python interpreter, bash), execution must be confined to an isolated sandbox (e.g., E2B, Modal, or equivalent container-based runtime). Direct execution on host infrastructure is prohibited.<br><br>**PII & data minimization:** Agents must not log, store, or forward Personally Identifiable Information unless explicitly required by the use case and covered by a data protection impact assessment (DPIA). PII detection (e.g., Presidio, Google DLP) must be integrated in the agent\'s output pipeline before any persistence or forwarding. |
| **Scale** | `AI-GUI-07C` | **Resource Budgeting:** Every agentic session must have enforced `max_iterations`, `max_token_usage`, and/or `max_cost` thresholds to prevent recursive loops and "token-burn."<br><br>**Failure Integrity:** In the event of a tool or API failure, agents must be engineered to report the specific error, halt gracefully, and never silently produce a partial or hallucinated result as if it were complete.<br><br>**Escalation Thresholds:** If an agent\'s reasoning confidence falls below a set limit, or if a tool fails repeatedly, the system must pause and escalate to a human supervisor with a structured summary of the failed state.<br><br>**MCP server governance:** Every MCP server exposed by the platform must be registered in a central catalog with its schema, owner, access scope, and SLA. Unregistered MCP servers must not be accessible to production agents. |

---

#### Evaluation
*Capabilities: model monitoring*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-08A` | **Exploratory Data Analysis (EDA):** A comprehensive analysis of the data must be conducted and documented to evaluate content, identify potential bias, and assess critical quality dimensions.<br><br>**Testing:** Functional validation must be performed to ensure the model\'s logic remains reliable and resilient before moving to User Acceptance Testing (UAT).<br><br>**Performance metric:** Performance indicators must be co-defined by the technical team and User Researchers. Priority must be given to "Direct Metrics" that isolate the model\'s specific performance (e.g., Precision, Recall, BLEU, ROUGE, faithfulness, answer relevance) as opposed to "Proximate Business Metrics" (e.g., total sales or plant throughput) which are susceptible to external environmental noise and confounding variables.<br><br>**LLM-as-judge:** For generative outputs where ground truth is unavailable or expensive to label, an LLM-as-judge evaluation methodology (e.g., using a stronger model to score outputs on a rubric) must be documented and validated for bias before adoption. |
| **MVP** | `AI-GUI-08B` | **Collecting feedback:** Basic feedback mechanisms must be designed to allow users to report incidents and data quality issues (e.g., thumbs up/down, free-text correction), enabling rapid handling and adjustment of the system based on real-world context changes. Feedback must be stored and linked to the originating model version and prompt version.<br><br>**RAG evaluation:** For Retrieval-Augmented Generation systems, retrieval quality must be evaluated independently from generation quality using dedicated frameworks (e.g., RAGAS, DeepEval) covering metrics such as: context precision, context recall, faithfulness, and answer relevance.<br><br>**Red teaming:** Before MVP release, the system must undergo a structured red teaming session — a systematic attempt to elicit unsafe, biased, or off-topic outputs. Results must be documented and remediation tracked. Automated adversarial probing tools (e.g., PyRIT, Garak) should be used to complement manual testing. |
| **Scale** | `AI-GUI-08C` | See **Validation Relevance Review** and **Drift & Accuracy Monitoring** in AI-GUI-06C.<br><br>**Continuous evaluation pipeline:** Automated evaluation runs must be triggered on every model or prompt update, comparing the new version against the previous baseline on a held-out golden dataset. Regressions must block deployment. |

---

#### Knowledge & Retrieval
*Capabilities: KB/RAG, vector database, genAI XP*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-31A` | **RAG baseline:** For use cases requiring grounding on proprietary documents or structured knowledge, Retrieval-Augmented Generation (RAG) is the default pattern before considering fine-tuning. The retrieval pipeline must be versioned and evaluated independently from the generation step.<br><br>**Chunking strategy:** Documents must be split into semantically coherent chunks. The chunking method (fixed-size, recursive, semantic, or document-structure-aware) must be chosen and documented based on document type. Chunk size and overlap must be tuned and recorded as hyperparameters.<br><br>**Embedding model:** The embedding model used to encode chunks must be explicitly pinned (model name + version). Switching embedding models requires full index re-generation.<br><br>**Vector database:** A Group-approved vector store must be used (e.g., Vertex AI Vector Search, pgvector, Weaviate). The choice must be justified based on scale, latency requirements, and filtering needs. |
| **MVP** | `AI-GUI-31B` | **Hybrid search:** Production retrieval must combine dense vector search (semantic similarity) with sparse keyword search (BM25 or equivalent) to improve recall on exact-match and rare-term queries.<br><br>**Reranking:** A reranker (cross-encoder or LLM-based) must be applied after initial retrieval to improve precision before passing context to the generation model. The top-K retrieval and top-N reranking values must be documented and tuned.<br><br>**Metadata filtering:** Chunks must be enriched with structured metadata (e.g., source, date, document type, confidentiality level) to enable pre-filtering that restricts retrieval to documents the user is authorized to access.<br><br>**Semantic cache:** For high-traffic deployments, a semantic cache must be implemented to return stored responses for semantically equivalent queries, reducing latency and token costs. |
| **Scale** | `AI-GUI-31C` | **Retrieval evaluation:** Retrieval quality must be continuously monitored using metrics such as Mean Reciprocal Rank (MRR), Normalized Discounted Cumulative Gain (NDCG), and hit rate on a curated question-answer golden set.<br><br>**Index versioning & lifecycle:** Index builds must be versioned and reproducible. Automated pipelines must handle incremental updates (new document ingestion, document deletion) without requiring full re-indexing.<br><br>**Multi-vector & multi-index strategies:** For heterogeneous corpora, specialized indexes (by document type, language, or domain) with an intelligent router must be preferred over a single monolithic index. |

---

#### AI Observability & Feedback Loop
*Capabilities: model monitoring, observability*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-32A` | **LLM tracing:** Every model call must emit a structured trace capturing: model name, version, prompt tokens, completion tokens, latency, and cost estimate. Traces must be queryable (e.g., via LangSmith, Vertex AI Tracing, or OpenTelemetry-compatible backend).<br><br>**Baseline metrics:** From the first experiment, track the following LLM-specific metrics:<br>• **TTFT** (Time To First Token): perceived responsiveness<br>• **Total latency** (end-to-end response time)<br>• **Token usage** (input/output per call and cumulative)<br>• **Cost per call** and cumulative cost |
| **MVP** | `AI-GUI-32B` | **User feedback capture:** Explicit user feedback (thumbs up/down, corrections, escalations) must be captured, stored, and linked to the exact model version, prompt version, and retrieved context (for RAG systems). Feedback must feed a structured improvement backlog.<br><br>**LLM-specific dashboards:** Monitoring dashboards must surface AI-specific signals in addition to standard infra metrics: output quality scores, hallucination rate (if measurable), refusal rate, token cost trends, and cache hit rate.<br><br>**Anomaly detection:** Automated alerts must fire when: latency exceeds SLO thresholds, token cost spikes abnormally, refusal rate increases significantly, or output quality scores drop below a defined baseline. |
| **Scale** | `AI-GUI-32C` | **Model lifecycle automation:** The observability layer must feed automated model lifecycle decisions:<br>• **Shadow mode:** route a subset of requests to a new model version in read-only mode and compare outputs to the production model before promoting.<br>• **Canary rollout:** gradually shift live traffic to the new version (e.g., 5% → 25% → 100%) with automated rollback if quality metrics degrade.<br>• **Retraining triggers:** drift signals (data drift, concept drift, quality score degradation) must automatically open a retraining ticket or trigger a retraining pipeline.<br><br>**Long-term audit trail:** All model inputs, outputs, and decisions must be retained in immutable storage for the duration required by compliance obligations, with the model version, user identity (pseudonymized), and timestamp recorded for each entry. |

---

### Data Engineering

#### Data Sources
*Capabilities: data platform*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-09A` | **Centralized Storage:** All datasets must be stored in secure, backed-up, and shared environments (e.g., Cloud Buckets or Group-approved shared drives) to ensure availability and prevent data loss.<br><br>**Source Lineage:** The origin of all data sources must be clearly documented and traceable to ensure the integrity of the training set.<br><br>**Compliance:** Preliminary checks must be performed by the data owner (accountable for security) to ensure data sources respect intellectual property rights, GDPR, and [[confidentiality levels]{.underline}](https://docs.google.com/document/d/1Ex6WDC3Sc4AsExlFOzqW1au5asMYhNVgGJtiuKwXIi4/edit?tab=t.0) for sensitive information. |
| **MVP** | `AI-GUI-09B` | **Automated Integration:** Data sources must be integrated into automated and orchestrated pipelines to ensure reliability and resilience.<br><br>**Standardized Nomenclature:** Processed data must follow defined Group nomenclature and [[Unified Data Platform (UDP)]{.underline}](https://docs.google.com/presentation/d/1s3ohmWhWV0emAO_3zQOm7004oDvlNyzrLBPr2NJqv4A/edit?slide=id.g2b4a7758726_0_2091#slide=id.g2b4a7758726_0_2091) architecture.<br><br>**Quality Dimensions:** Automated unit tests must validate critical data quality dimensions (e.g. unicity, completeness) before data enters the model. |
| **Scale** | `AI-GUI-09C` | **Proactive Surveillance:** Data quality must be continuously monitored in production to identify potential issues or inadequacy that could lead to model bias.<br><br>**Automated Alerting:** Real-time alerts must be configured to trigger upon detection of data anomalies, enabling rapid handling of incidents.<br><br>**Single Source of Truth (SSOT):** You must follow [[Group standards]{.underline}](https://sites.google.com/airliquide.com/udp/understand/the-al-data-platform) to prevent data duplication and ensure the SSOT is identified, maintaining data integrity across the organization.<br><br>**Data Lifecycle Optimization:** Implement automated lifecycle policies that transition aging data to "Cold" storage classes or trigger permanent deletion based on retention policies. Define specific TTL (Time-to-Live) settings to reduce redundant storage costs (e.g. in non-production environments). |

---

#### Processing
*Capabilities: data platform*

| Phase | ID                        | Requirements |
|---|---------------------------|---|
| **Experiment** | <nobr>`AI-GUI-10A`</nobr> | **Standardized Tooling:** Processing engines must utilize Group-validated tools (e.g., dbt, Airbyte, pyspark) to ensure compatibility with existing infrastructure and security protocols.<br><br>**Separation of Concerns:** Application configuration and sensitive secrets must be stored separately from the source code (e.g., using environment variables or vault services) to protect system integrity. |
| **MVP** | `AI-GUI-10B`              | **Automated Orchestration:** Processing tasks must be managed by an orchestration layer (e.g., Airflow) to handle dependencies, retries, and failure logging automatically.<br><br>**Incident Reporting Integration:** Orchestration must be linked to logging tools to ensure that any processing failures are reported and analyzed immediately.<br><br>**Resource Budgeting:** Processing jobs should be monitored to avoid excessive compute costs. |
| **Scale** | `AI-GUI-10C`              | **Performance Engineering:** If relevant, data should be partitioned (e.g., Hive-style `dt=YYYY-MM-DD/`), sharded, or indexed to guarantee fast retrieval and low-latency outputs. Pipelines should prioritize delta/incremental loads over full refreshes. High-frequency access patterns must utilize caching mechanisms to reduce redundant computation.<br><br>**Historical Traceability:** Data formats must support the history of modifications — utilizing event-driven architectures, snapshots, Delta formats, or Slowly Changing Dimensions (SCD) — to ensure auditability and recoverability.<br><br>**Automated Alerting:** Real-time alerts must be configured to trigger upon detection of abnormal computational costs. |

---

### Security

The DICP framework — **Disponibilité (Availability), Intégrité (Integrity), Confidentialité (Confidentiality), Preuve (Traceability)** — is the information security classification framework recommended by ANSSI and aligned with ISO 27001. Its application to AI systems introduces structural tensions absent from classical information systems: availability becomes qualitative, integrity cannot always be verified by checksum, confidentiality risks may be inherent to the model itself, and proof of a decision requires archiving the full execution context.

#### AI Availability
*Capabilities: model monitoring, orchestration*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-33A` | **Third-party inference SLA:** When relying on external model APIs (e.g., Vertex AI, Azure OpenAI), document the provider\'s SLA and assess the impact of downtime or throttling on the use case. API-dependent availability is outside the team\'s control and must be factored into the risk assessment.<br><br>**Functional availability baseline:** Define what "available" means for the use case beyond uptime: acceptable latency thresholds, minimum output quality, and quota limits must be documented as functional availability criteria. |
| **MVP** | `AI-GUI-33B` | **Fallback strategy:** Production systems must implement a documented fallback strategy for inference endpoint failures: degraded mode (simpler local model), graceful error messaging, or human escalation. Silent failure is prohibited.<br><br>**Functional drift detection:** Monitoring must include output quality metrics (see AI-GUI-32) in addition to infrastructure uptime probes. A model that is technically "up" but whose response quality has degraded constitutes a functional availability failure. |
| **Scale** | `AI-GUI-33C` | **Multi-region / multi-provider resilience:** High-criticality inference workloads must define a provider redundancy strategy (active-passive or active-active) to avoid single-provider dependency. Contractual SLAs must be backed by circuit-breaker patterns in the serving layer.<br><br>**Capacity planning:** Token quotas, request throughput limits, and cold-start latency must be load-tested before scale rollout. Quota exhaustion scenarios must be covered by automated alerting and backpressure mechanisms. |

---

#### AI Integrity
*Capabilities: model versioning, model repository, responsible AI*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-34A` | **Training data integrity:** The provenance and integrity of training datasets must be documented. Any known or suspected corruption, bias, or poisoning risk must be explicitly disclosed (see AI-GUI-06A Bias and Limitation Disclosure).<br><br>**Model artifact signing:** Model weights, ONNX exports, and checkpoints must be hashed (SHA-256 minimum) and the hash stored alongside the artifact in the model registry. Silent substitution of model weights constitutes an AI supply chain attack. |
| **MVP** | `AI-GUI-34B` | **Output validation guardrails:** Model outputs must pass through validation guardrails (e.g., NeMo Guardrails, Llama Guard, or equivalent) before being surfaced to users or downstream systems. Outputs that fail validation must be blocked and logged, not silently degraded.<br><br>**Environment separation:** Training and serving environments must be strictly isolated. A model artifact promoted to production must be immutable — no in-place modification of weights or configuration is permitted post-promotion. |
| **Scale** | `AI-GUI-34C` | **Adversarial robustness testing:** Before scale deployment, models must undergo structured adversarial input testing (data poisoning simulation, prompt injection, boundary inputs) to assess integrity under attack conditions. Results must be documented and remediation tracked.<br><br>**Continuous artifact integrity checks:** The CI/CD pipeline must verify artifact hashes at each promotion stage (Staging → Production). Any hash mismatch must block deployment and trigger an incident. |

---

#### AI Confidentiality
*Capabilities: responsible AI, genAI XP*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-35A` | **Training data anonymization:** Models must not be trained on raw PII or confidential data unless a Data Protection Impact Assessment (DPIA) has been completed. Differential privacy or anonymization techniques must be applied where required.<br><br>**Prompt confidentiality:** System prompts must be treated as confidential artifacts. They must not be logged in plain text in shared observability tools, and access must be restricted to authorized team members. |
| **MVP** | `AI-GUI-35B` | **RAG access control at chunk level:** In RAG architectures, access control must be enforced at the chunk/document level, not only at the application layer. A user must only retrieve chunks they are authorized to access based on their identity and confidentiality classification (see AI-GUI-31B Metadata filtering).<br><br>**Tenant isolation:** In multi-user or multi-tenant inference deployments, prompt context (including conversation history and retrieved documents) must be strictly isolated between tenants. Cross-tenant context leakage must be tested before production release.<br><br>**Prompt injection defense:** Systems must implement input sanitization and prompt injection detection to prevent users from extracting system prompts or overriding model instructions via crafted inputs. |
| **Scale** | `AI-GUI-35C` | **Membership inference risk assessment:** For models fine-tuned on proprietary or sensitive datasets, a membership inference risk assessment must be conducted to evaluate the risk of data exfiltration via model querying. Mitigations (output filtering, query rate limiting) must be documented.<br><br>**Confidentiality-aware output routing:** If a response is derived from confidential or restricted data, the serving layer must tag the output with the corresponding confidentiality level and enforce downstream handling rules (see AI-GUI-29C High-Sensitivity Alerts). |

---

#### AI Traceability
*Capabilities: model monitoring, observability*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-36A` | **Inference context logging:** Every model call must log the exact execution context required for auditability: model name and version, prompt hash or version, temperature and sampling parameters, input token count, and timestamp (see AI-GUI-32A LLM tracing). Logging of raw inputs/outputs must comply with the applicable data confidentiality level.<br><br>**Non-determinism disclosure:** The non-deterministic nature of LLM outputs (at temperature > 0) must be documented in the system\'s risk assessment. Where reproducibility is a compliance requirement, temperature must be set to 0 and the random seed pinned. |
| **MVP** | `AI-GUI-36B` | **Decision auditability:** For any AI-assisted decision that may affect a user or business outcome, the system must be able to reconstruct the full decision context: model version, prompt version, retrieved documents (if RAG), and the output produced. This audit trail must be queryable and retained for the duration required by the applicable compliance framework.<br><br>**Explainability for high-risk decisions:** Where AI outputs inform decisions classified as high-risk under the EU AI Act or internal governance frameworks, the system must expose an explainability mechanism (attention maps, SHAP values, chain-of-thought trace, or LLM-as-judge scoring) to support human review. |
| **Scale** | `AI-GUI-36C` | **Immutable audit log:** All model inputs, outputs, and decisions must be stored in immutable, append-only storage (e.g., GCS with object versioning and retention lock, or equivalent). The log must include model version, user identity (pseudonymized), timestamp, and confidentiality classification for each entry.<br><br>**DPIA trigger:** Any AI processing involving profiling, automated decision-making, or sensitive personal data must systematically trigger a Data Protection Impact Assessment (DPIA / AIPD). The DPIA must be reviewed whenever the model, data sources, or use case scope change materially.<br><br>**AI Act compliance mapping:** For systems in scope of the EU AI Act, a compliance mapping must document the risk classification, required conformity assessment, and technical controls in place for each of the DICP criteria. |

---

### User Experience & Documentation

#### Chatbot Interfaces
*Capabilities: exposition*

| Phase | ID | Requirements |
|---|---|---|
| **Experiment** | `AI-GUI-29A` | **Mandatory Self-Identification:** Interfaces must explicitly disclose their non-human nature at the initiation of every session. Systems must avoid simulating human emotions or "sentience" that could lead to over-reliance or misplaced trust by the employee.<br><br>**Contextual Citation & Source Grounding:** Content-based generated output must provide granular, inline citations to the original source material. Cited documents should be accessible to the user based on their existing access rights, or provide a clear path to request access.<br><br>**Session & Authentication:** Every chatbot session must be authenticated (SSO/JWT) and tied to a user identity. Anonymous sessions are prohibited for any use case involving Group data. |
| **MVP** | `AI-GUI-29B` | **Asynchronous Communication (SSE):** During long-running inference tasks, responses should be delivered via Server-Sent Events (SSE) or equivalent streaming protocols. This provides immediate visual feedback and prevents the perception of system failure.<br><br>**Cognitive "Thinking Trace":** For complex reasoning, the interface should provide an expandable "thinking trace" (Chain-of-Thought). This allows users to understand the logic, sources, and limitations of the output before it is finalized.<br><br>**Confidence & uncertainty signals:** When the model\'s output is based on low-confidence retrieval or reasoning, the interface must surface an explicit uncertainty indicator rather than presenting the output as definitive. |
| **Scale** | `AI-GUI-29C` | **High-Sensitivity Alerts:** If a response is derived from "confidential secret" level data, the interface must display a prominent warning to inform the user of their specific responsibilities regarding the handling and further distribution of that output.<br><br>**Artifact & canvas outputs:** When the chatbot generates structured artifacts (code, documents, plans), these must be presented in a dedicated artifact/canvas panel, clearly distinguished from the conversational flow, and exportable with provenance metadata. |

---

## References

- GIO tech guides: [[https://tech-guides.apps.airliquide.com/]{.underline}](https://tech-guides.apps.airliquide.com/)
- Bluebook principles: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%5D&searchInAttachments=true)
- Bluebook CDIO: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard)

[^1]: Hereafter, when we refer to an AI project, we mean either classical ML or genAI project

[^2]: Except for edge cases we know are dependant on the hardware state even when the random seed is provided (e.g. training on GPU)

[^3]: Not to be confused with data engineering orchestration framework such as Airflow