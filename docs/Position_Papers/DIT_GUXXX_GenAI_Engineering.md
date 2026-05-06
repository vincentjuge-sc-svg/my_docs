---
title: DIT-GUXXX - GenAI Engineering Standards
description: AI & Model Engineering Standards for ML and Generative AI projects
author: D&IT
date: 2026-04
tags: [DIT, AI, ML, GenAI, Engineering, Standards]
level: 1
audience: [DIT]
doc-type: internal
hide:
  - navigation
---

> ⚠️ This document is a work in progress.

## Perimeter

With the acceleration of our digital transformation, establishing robust **AI & Model Engineering
standards** is essential to ensure long-term maintainability and foster reuse across the Group. This
document covers standards specific to Machine Learning (ML) and Generative AI (genAI)
projects\[^1\]: model engineering, data pipelines, and AI-specific user experience requirements.
These principles are mandatory for all AI developments on our platforms, including but not limited
to projects run on the Unified Data Platform (UDP) and Generative AI (genAI) Platform.

This document can be typically used for:

- Listing technical tasks to accomplish, and thus estimating the cost of development
- Checking a project has fulfilled all the AI-specific technical requirements in
  [preparation of a Technical and Architecture Design Authority (TADA)](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_VFSNKA11UjWHFGO1vn/VersionId_HEAD)
- Sharing our best practices as part of the onboarding of a new AI team member
- Converging our technical stack to our platform standards

> For general software development best practices (code versioning, infrastructure, security, UX),
> refer to the companion document:
> [**Data & AI Engineering Standards - Development Best Practices**](./Data_&_AI_Engineering_Standards_%E2%80%94_Development_Best_Practices.md).

## Platform capabilities

According to principle
[DIT-GP03-2](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UzDHJuk2fe3x3Dwf4u/VersionId_HEAD),
we attach to each standard the relevant platform capability enabled to ensure modularity and
reusability. A capability is a building block of the technical solution. They are described in the
following diagram:

![](./schemas/data_ai_architecture_1.drawio.png)

*Figure: overview capabilities of the Data & AI Platform*

- **genAI:** capabilities split between workplace-empowered tools (e.g. self-service agents such as
  Gemini chatbot or NotebookLM) and self-managed genAI products (e.g. Buying or ALign chatbots).
- **Cross capabilities:** capabilities required by both classical ML and genAI applications. Best
  practices encountered in software and data engineering - such as Software Development LifeCycle
  (SDLC) and Continuous Integration Continuous Deployment (CI/CD) - are extended to traditional and
  generative AI applications.

### GenAI-specific capabilities

The following schema describes the capabilities enabled by the GenAI platform, which are detailed in
the chapters below.

![](./schemas/DIT_GUXXX_GenAI_Capabilities.drawio.png)

## Project lifecycle

We will distinguish standards depending on the development phase. As a reminder, we describe below
the 3 phases an AI project goes through with Go/NoGo gate:

![Project Lifecycle](./images/image3.png)

We provide them for each topic at each phase. They must be understood as minimal requirements. For
ease of reference, we associate to each principle = (topic × phase) a unique identifier
**AI-GUI-NN{A,B,C}**, the last letter indicating whether the principle applies to the **A:**
experiment, **B:** MVP or **C:** scale phase.

### Experiment

- **Purpose:** estimate value vs feasibility; fail fast with lean team
- **Desired outcome:**
  - Model performance assessed on a validated data sample
  - Run in a sandbox, not integrated to production systems
  - Access to demo/beta tester
  - Documentation of setup, used data assets and code to reproduce the experiment

### MVP

- **Purpose:** 1st release in production with distinct teams for build and maintenance
- **Desired outcome:**
  - Commitment to reach a performance metric (e.g. accuracy)
  - Data sources are integrated into our ingestion pipeline
  - Application is accessible to some pilot business users
  - Security has been validated
  - Documentation includes the operating manual
  - Basic monitoring (model and app)
  - Distinct dev vs prod environments deployed with DevOps best practices

### Scale

- **Purpose:** deployment at scale; roll out countries with distinct teams for build, deploy, and
  maintenance
- **Desired outcome:**
  - High availability
  - Disaster recovery
  - Full DevOps/MLOps automation

## Standards and Patterns

The standards outlined below are an application of core principles found in the
[bluebook principles](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%7B%22column%22:%22V3kjvlGsiyk0q1L48w%22,%22value%22:%5B%22V3kj6hx5Wz72UAlBSa%22%5D,%22operator%22:%22IN%22%7D%5D&searchInAttachments=true),
and in particular in
[DIT-GT06](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_UyGd7cE6xNaDerZoy2/VersionId_HEAD)
and the [AI charter](https://drive.google.com/file/d/1chi3R5aphGFIuQ2GDCT_3eVlIf4FU3s3/view). We
remind below those which will most influence the present standards:

- Assessing and controlling the potential risks associated with AI systems
- Ensuring the reliability and resilience of AI systems
- Safeguarding stakeholder's personal data
- Facilitating the development of explainable and transparent AI systems
- Deploying sustainable AI systems

Standards are organized into themes > topics (e.g. Model Engineering > Programming Language).

The subsequent phase inherits and overrides (whenever applicable) the specifications of the previous
stage. To each topic we attach the enabled capability listed in Section
[Platform Capabilities](#platform-capabilities).

The diagram below represents the GenAI pattern map that these standards are designed to cover:

![GenAI Patterns Map](./schemas/ai_app_patterns_map_1.drawio.png)

### `AI-GUI-03` Agent and Orchestration Framework

*Capabilities: agent management, guardrails, training inference pipeline, orchestration*

> **Positioning:** This section governs the **pipeline level** of a GenAI system – how steps are
> sequenced, how control flow is structured, and which constraints apply to the workflow as a whole.
> It defines rules that hold regardless of whether each step is implemented by an LLM call, a tool,
> or a subagent. Requirements specific to an individual agent's runtime behavior (harness,
> sandboxing, inter-agent communication) are covered in AI-GUI-07.

**`AI-GUI-03A`** - Experiment

- **Standard framework:** Rely on an established orchestration framework suited to the use case
  type. GenAI / agentic workflows: ADK (Agent Development Kit), LangGraph, LlamaIndex. The choice
  must be justified; avoid custom orchestration logic that reinvents existing primitives.
- **Orchestration patterns:** Select the appropriate control-flow pattern for your use case and
  document the choice:
  - **Sequential chain:** linear step execution, suited for deterministic pipelines.
  - **Conditional routing:** branch logic based on model output or metadata (e.g., router →
    specialized sub-agent).
  - **State machine:** explicit states and transitions, suited for multi-turn interactions with
    memory.
  - **ReAct (Reason + Act):** interleaved reasoning and tool-use steps; the recommended baseline
    pattern for tool-augmented agents. The agent alternates between thinking steps and action steps
    until a stopping condition is met. The stopping condition must be explicit and defined at the
    harness level, not delegated to the model's judgment.
  - **Plan-and-Execute:** a planner component generates a structured task list upfront; one or more
    executor components carry out each step sequentially or in parallel. Suited for long-horizon
    tasks where the scope is partially predictable. The plan itself must be logged and versioned
    alongside the execution trace.
  - **Multi-agent:** coordinated ensemble of specialized agents (see AI-GUI-07); use when the task
    requires distinct domain expertise, parallel workstreams, or horizontal scaling of reasoning.
    The coordination topology (supervisor, peer-to-peer handoff, blackboard) must be explicitly
    documented.

![Orchestration patterns](./images/orchestration_patterns.png)

- **Tool use policy:** The set of tools accessible within the pipeline must be explicitly defined at
  design time and never inherited implicitly from the framework defaults:
  - Each tool must be individually whitelisted; wildcard or unrestricted access is prohibited.
  - The tool set must be limited to the functional minimum required for the specific use case
    (principle of least privilege).
  - Each tool must expose a typed schema (OpenAPI or MCP-compatible); untyped or free-form tool
    signatures are prohibited (see AI-GUI-07A).
  - Any extension of the tool set after initial design must go through a change review and be
    reflected in the documented capability inventory.

**`AI-GUI-03B`** - MVP

- **Basic guardrails:** Guardrails are set up at the pipeline level to prevent misuse of the
  application. At minimum:
  - Input validation: length limits, schema enforcement, and prompt injection detection
    (pattern-based or model-based classifier).
  - Output filtering: content policy enforcement and PII detection before delivery to the caller.
  - Rate limiting per authenticated identity, with a separate burst limit and a sustained-rate
    limit.
  - Domain restriction: the guardrail layer must enforce a configurable allowlist of permitted
    topics or operation types; requests outside scope must be rejected with a structured error, not
    silently re-routed. Guardrails operate at two levels: a low-level NSFW check enforced by the
    model provider (not configurable), and a business-scope guardrail enforced at the orchestration
    layer to ensure the pipeline responds within the boundaries of the use case.

![](./schemas/guardrails_diagram_en.drawio.png)

- **Context window management:** Implement an explicit strategy to prevent context overflow:
  - Chat memory: windowed (last N turns), summarization-based, or token-trimming.
  - For long documents: chunk-and-retrieve rather than loading full content in context.
- **Autonomy limits and human-in-the-loop (HITL):** The orchestration framework must enforce
  explicit autonomy limits independently of any agent's own confidence or reasoning:
  - **Critical operation gates:** operations classified as critical - including data deletion,
    significant financial transactions, or privilege escalation - must trigger a mandatory human
    authorization step hardcoded at the orchestration layer. An agent's internal confidence score is
    not a valid substitute for explicit human approval, regardless of its magnitude.
  - **HITL checkpoints:** the framework must support configurable pause-and-confirm checkpoints
    between orchestration steps, allowing operators to inject human review at any stage of a
    workflow without modifying agent logic. Checkpoints must be logged as first-class trace events.
- **Session execution budgets:** Every pipeline session must operate within enforced execution
  budgets defined at the framework level, not within any individual agent's logic:
  - `max_iterations`: maximum number of reasoning/action cycles before the session is forcibly
    terminated.
  - `max_token_usage`: cumulative token budget (input + output) across all model calls within the
    session.
  - `max_cost`: estimated cost ceiling; the framework must terminate the session and emit a
    structured alert when this threshold is approached or reached.
  - Budget exhaustion must result in a graceful halt with a structured summary of the session state;
    partial or hallucinated completions presented as final outputs are prohibited.
- **End-to-end trace emission:** Each orchestration step must emit a structured trace event
  capturing: step type (model call, tool call, routing decision, HITL checkpoint), input/output
  payload hash, latency, token usage, and cost contribution. Traces must be correlated by a session
  ID to allow end-to-end reconstruction of the pipeline's decision path (see AI-GUI-32B and
  AI-GUI-39B).

**`AI-GUI-03C`** - Scale

- **Framework observability compatibility:** The orchestration framework must be natively compatible
  with or instrumented for the observability stack defined in AI-GUI-39: experiment tracking,
  OpenTelemetry-compatible tracing backend, guardrails enforcement reporting, and HITL event
  logging.
- **Failure handling:** Orchestration must implement retry logic with exponential back-off,
  dead-letter queues for unrecoverable failures, and structured error propagation between steps.
- **Budget enforcement at infrastructure level:** Execution budgets defined in AI-GUI-03B must be
  enforced at the infrastructure layer, not only in application code:
  - Budgets must be configurable per workflow type, per user, and per tenant.
  - Budget exhaustion events must feed the observability layer (see AI-GUI-32C) and trigger
    automated alerts to the on-call team.
  - Historical budget consumption data must be retained to support capacity planning and cost
    optimization cycles.
- **Decision traceability and audit:** At scale, the orchestration layer must guarantee end-to-end
  decision traceability across the full pipeline lifecycle:
  - Every step - tool invocation, sub-agent delegation, routing decision, HITL trigger, and session
    termination - must be recorded in an immutable, append-only trace store with a causal link to
    the initiating user request.
  - Traces must be queryable by session ID, user identity (pseudonymized), workflow type, and time
    range to support incident investigation and compliance audit.
  - The trace schema must be versioned; any breaking change requires a migration plan to preserve
    retroactive queryability.
  - Trace retention duration must align with the applicable compliance framework (see AI-GUI-36C).

### `AI-GUI-04` Model Origin

*Capabilities: LLM model garden, genAI XP, responsible AI*

**`AI-GUI-04A`** - Experiment

- **Google first:** You should first assess Google models (Gemini, Gemma) from Vertex AI as a
  baseline. Alternative models (e.g., Bedrock, Anthropic, Qwen, Mistral) may only be considered if a
  performance benchmark demonstrates a significant advantage in accuracy, latency, or cost that
  cannot be met by the baseline models. Any model must be accessed through Vertex AI Model Garden.
  Models that are known for generating content out of our code of conduct must be avoided.
- **Compliance with confidentiality level:** When manipulating confidential secret data, only the
  Google models are authorized.
- **Model access layer:** Never call model provider APIs directly from application code. All model
  calls must be routed through a unified access layer (e.g., Portkey, LiteLLM, or Vertex AI) to
  ensure consistent logging, rate limiting, and provider fallback.
- **EU AI Act pre-screening:** Before selecting a model and committing to a use case, the team must
  conduct an initial EU AI Act risk classification. Use cases falling into the high-risk category
  (as defined in Annex III of the EU AI Act - including systems used in employment decisions,
  critical infrastructure, education, safety components) must be flagged before the experiment gate
  and follow the additional requirements defined in AI-GUI-38. Use cases involving unacceptable risk
  practices (social scoring, real-time biometric surveillance in public spaces, subliminal
  manipulation) are prohibited and must not proceed.

### `AI-GUI-05` Prompt Engineering

*Capabilities: LLM, model versioning*

**`AI-GUI-05A`** - Experiment

- **System vs user prompt:** System and user prompts must be separated and logged. Adhere to model
  provider best practices for optimal performance. System prompts must comply with
  [[BlueBook writing guidelines]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UjDXFhWwFM8xXfp5Hm/VersionId_HEAD)
  and the
  [[group code of conduct]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UmiblU11y3m4PYetpF/VersionId_HEAD).
- **Prompt templating:** Prompts must use a templating mechanism (e.g., Jinja2, LangChain
  PromptTemplate) to separate static instructions from dynamic variables. Hardcoded prompt strings
  concatenated at runtime are prohibited in production code.
- **Structured output:** When the application requires a structured response (e.g., JSON, table),
  enforce output format explicitly:
  - Prefer native model features (JSON mode, response schema) over post-hoc parsing when available.
  - Define the expected schema using a typed contract (e.g., Pydantic model) that is shared between
    the prompt definition and the downstream consumer.

**`AI-GUI-05B`** - MVP

- **Versioned system prompt:** System prompts must be treated as a first-class model artifact:
  stored in the code repository, versioned with semantic tags, and any change logged with its
  rationale. Prompt management tooling (e.g., LangSmith, PromptLayer, or equivalent) is recommended.
- **Memory strategy:** The conversation memory architecture must be explicitly chosen and
  documented:
  - **Window memory:** retain last N turns - simple, bounded, suitable for short sessions
  - **Summary memory:** compress history via an LLM call - suitable for long sessions requiring
    continuity
  - **Long-term memory:** persist key facts across sessions in a structured store - required when
    personalization or context carry-over is a product requirement

**`AI-GUI-05C`** - Scale

- **Prompt Optimization:** Prompts must be optimized to reduce costs by limiting the number of
  input/output tokens. For multi-turn interactions, you should compress and/or limit the
  conversation history whenever possible. Implement **semantic caching** (e.g., GPTCache, Redis with
  vector similarity) to avoid redundant model calls for semantically equivalent queries.
- **Validation at Boundaries:** Data entering or leaving the model must be validated against a
  Pydantic schema at runtime. If a model returns an extra field not in the schema, the system must
  trigger a `ValidationError` rather than attempting to process it. Tool call arguments must be
  schema-validated before execution.
- **Multimodal inputs:** When handling non-text inputs (images, audio, documents), implement format
  validation, size limits, and content moderation before passing to the model.

### `AI-GUI-06` GenAI Fine-Tuning

*Capabilities: training inference pipeline, model versioning, model monitoring, genAI XP*

> **Positioning:** Fine-tuning a foundation model is a high-cost, high-risk operation that must be
> justified before it is undertaken. This section governs the full lifecycle of GenAI fine-tuning:
> from the decision gate (should we fine-tune at all?) through dataset construction, training,
> evaluation, and production promotion. It is distinct from classical ML training standards and
> applies exclusively to the adaptation of pre-trained large language models.

**`AI-GUI-06GA`** - Experiment

- **Fine-tuning as a last resort:** Fine-tuning must only be considered after the following
  alternatives have been evaluated and documented as insufficient for the use case:

  | Adaptation strategy    | When it is sufficient                                                                                                             |
  | ---------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
  | **Prompt engineering** | The model already has the required knowledge; the gap is in output format, tone, or instruction-following                         |
  | **Few-shot prompting** | The task pattern is learnable from 3–10 in-context examples without latency or cost constraints                                   |
  | **RAG**                | The gap is a knowledge gap (proprietary documents, recent data) rather than a behavioral gap                                      |
  | **Fine-tuning**        | The model must learn a stable behavior, style, or domain-specific vocabulary that cannot be reliably induced by the above methods |

  The justification for fine-tuning must be documented and reviewed at the experiment gate. Choosing
  fine-tuning without this evaluation is prohibited.

- **Adaptation method selection:** When fine-tuning is justified, the adaptation method must be
  explicitly chosen and documented:

  - **Full fine-tuning:** all model weights are updated. Reserved for cases where deep behavioral
    change is required and compute budget is available. Highest risk of catastrophic forgetting.
  - **PEFT - LoRA (Low-Rank Adaptation):** a small number of low-rank weight matrices are trained;
    base model weights are frozen. **Preferred method** for most use cases. Significantly reduces
    compute cost and catastrophic forgetting risk.
  - **PEFT - QLoRA:** LoRA applied to a quantized base model (4-bit). Preferred when GPU memory is
    the binding constraint.
  - **Instruction tuning:** fine-tuning on a curated dataset of (instruction, response) pairs to
    improve task-following behavior. Compatible with LoRA/QLoRA.
  - **Alignment fine-tuning (DPO / RLHF):** fine-tuning on human preference data to align model
    outputs with desired behavior. Required when the use case involves subjective quality judgments
    or safety-critical output control. Must involve a human annotation process with documented
    guidelines. Full fine-tuning must be justified against PEFT alternatives; defaulting to full
    fine-tuning without a documented rationale is prohibited.

- **Catastrophic forgetting assessment:** Before committing to fine-tuning, the team must assess and
  document the risk of catastrophic forgetting - the degradation of the base model's general
  capabilities induced by fine-tuning on a narrow dataset:

  - A pre-fine-tuning baseline evaluation must be run on a general capability benchmark (e.g., MMLU,
    HellaSwag, or an internal golden set covering tasks adjacent to the use case).
  - The same benchmark must be re-run post-fine-tuning. Any significant regression on out-of-domain
    tasks must be documented and accepted with stakeholder sign-off, or mitigated (e.g., by reducing
    learning rate, using LoRA, or reducing dataset size).
  - Full fine-tuning carries the highest forgetting risk and requires explicit forgetting mitigation
    (regularization, replay datasets, or conservative learning rate).

- **Instruction dataset construction:** Fine-tuning datasets must be constructed according to
  documented quality standards:

  - **Format:** datasets must use a standardized instruction format (e.g., ShareGPT, Alpaca, or
    OpenAI chat format). The chosen format must match the base model's expected chat template.
  - **Minimum viable size:** document the rationale for dataset size. As a guideline, instruction
    tuning requires a minimum of ~500 high-quality examples to produce stable behavioral change;
    below this threshold, few-shot prompting is likely sufficient.
  - **Quality over quantity:** a small, high-quality, human-reviewed dataset consistently
    outperforms a large, noisy, automatically generated one. Each example must be reviewed for
    correctness, tone, and alignment with the use case scope.
  - **Bias and coverage audit:** the dataset must be audited for topic coverage gaps and demographic
    or linguistic biases before training begins. Any known limitation must be documented.
  - **Train / validation / test split:** a held-out test set must be reserved exclusively for
    post-training evaluation and never used during training or hyperparameter tuning.
  - **Data provenance:** the origin of every example (human-written, LLM-generated, scraped,
    annotated) must be documented. LLM-generated training data must not be derived from models
    subject to terms of service that prohibit training use (e.g., OpenAI's terms as of their current
    policy).

- **Experiment tracking:** Every fine-tuning run must be logged in an experiment tracking tool
  (e.g., Vertex AI Experiments, Weights & Biases, MLflow) capturing: base model name and version,
  adaptation method, dataset version, hyperparameters (learning rate, batch size, epochs, LoRA rank,
  and alpha if applicable), hardware configuration, and training duration. Runs must be reproducible
  from logged metadata alone.

**`AI-GUI-06GB`** - MVP

- **Hyperparameter documentation:** The following hyperparameters must be documented and justified
  for any production fine-tuning run:

  | Parameter                          | Notes                                                                          |
  | ---------------------------------- | ------------------------------------------------------------------------------ |
  | Learning rate                      | Use a lower rate than pre-training (typically 1e-4 to 1e-5 for LoRA)           |
  | Batch size & gradient accumulation | Document effective batch size                                                  |
  | Number of epochs                   | Evaluate on validation set at each epoch; stop at peak validation performance  |
  | LoRA rank (`r`) and alpha          | Higher rank = more capacity but higher forgetting risk; document the trade-off |
  | Quantization level (QLoRA)         | 4-bit vs 8-bit; document precision trade-off                                   |
  | Warmup steps                       | Required to stabilize early training                                           |

- **Evaluation framework:** Post-fine-tuning evaluation must combine automated metrics and
  model-based evaluation:

  - **Task-specific automated metrics:** choose the metric appropriate to the output type:
    - Classification / extraction tasks: precision, recall, F1 on the held-out test set.
    - Text generation tasks: ROUGE-L, BERTScore, or exact match, depending on expected output
      variability.
    - Instruction-following tasks: pass rate on a structured rubric evaluated by an LLM-as-judge
      (see AI-GUI-08A), with the rubric and judge model versioned alongside the evaluation results.
  - **Regression test against base model:** the fine-tuned model must be compared against the base
    model on both the task-specific test set and the general capability benchmark defined in
    AI-GUI-06GA. Any regression on general capabilities must be documented.
  - **Human evaluation sample:** a random sample of at least 50 outputs must be reviewed by a domain
    expert before production promotion. Evaluation criteria and reviewer identity must be logged.

- **Staged model promotion:** Fine-tuned model artifacts must follow a formal promotion pipeline
  before serving in production:

  - **Experiment:** training run validated on the held-out test set; forgetting assessment passed.
  - **Staging:** model integrated into the full application stack; end-to-end evaluation including
    guardrails, latency, and cost benchmarks.
  - **Production:** promotion requires sign-off from the AI System Owner; artifact hash recorded in
    the model registry (see AI-GUI-34B). Automated quality gates (task metric threshold, forgetting
    threshold, latency SLO) must be enforced at each transition. Manual promotion without passing
    automated gates is prohibited.

- **Adapter versioning:** LoRA adapters and instruction datasets must be versioned as first-class
  artifacts in the model registry, independently of the base model version. The combination (base
  model version × adapter version × dataset version) constitutes the full model identity and must be
  recorded for every production deployment.

- **Alignment dataset governance (DPO / RLHF):** When alignment fine-tuning is used, the preference
  dataset must comply with additional requirements:

  - Human annotators must follow a documented annotation guideline specifying the preference
    criteria, edge cases, and quality bar. Guidelines must be versioned alongside the dataset.
  - Inter-annotator agreement must be measured (Cohen's kappa or equivalent) and documented.
    Datasets with agreement below a configurable threshold (default: 0.7) must not be used for
    training without a remediation step.
  - Annotator identities must be pseudonymized in the stored dataset but traceable for audit
    purposes.

**`AI-GUI-06GC`** - Scale

- **Continuous fine-tuning pipeline:** At scale, fine-tuning must be industrialized as a
  reproducible, automated pipeline:
  - Dataset construction, training, evaluation, and promotion steps must each be implemented as
    versioned pipeline components (e.g., Vertex AI Pipelines, Kubeflow).
  - Retraining must be triggered by explicit signals: dataset drift (new examples significantly
    different from the training distribution), quality score degradation below a defined threshold,
    or a scheduled review cycle defined at MVP.
  - Ad-hoc, manually triggered retraining in production is prohibited without a documented trigger
    justification.
- **Drift monitoring for fine-tuned models:** Fine-tuned models are particularly sensitive to
  distribution shift because their behavioral alignment is narrowly defined by the training dataset.
  At scale, the following drift signals must be monitored:
  - **Input distribution drift:** statistical shift in the user queries relative to the training
    distribution (e.g., using embedding-space distance metrics).
  - **Output quality drift:** degradation in task-specific evaluation metrics on a rolling sample of
    live traffic, evaluated weekly at minimum using the LLM-as-judge pipeline defined in
    AI-GUI-06GB.
  - **Adapter staleness:** if the base model is updated by the provider, the existing adapter must
    be re-evaluated for compatibility and behavioral regression before the new base model is
    promoted to production.
- **Model lifecycle management:** Production fine-tuned models must support:
  - **Shadow deployment:** the new adapter version receives a subset of traffic in read-only mode;
    outputs are compared against the current production adapter before promotion.
  - **A/B testing:** controlled traffic split between adapter versions with statistical significance
    tracking on task metrics.
  - **Canary rollout:** gradual traffic shift (e.g., 5% → 25% → 100%) with automated rollback if
    quality metrics degrade below the thresholds defined in AI-GUI-06GB.
- **Efficiency mandate:** At scale, fine-tuning runs must be evaluated for efficiency:
  - **Quantization:** QLoRA (4-bit) must be the default for fine-tuning runs above 7B parameters
    unless a quality benchmark justifies full-precision training.
  - **Compute cost reporting:** every training run must report estimated CO₂ equivalent alongside
    compute cost (see AI-GUI-38C Environmental sustainability). Runs above the platform-defined
    threshold must be justified in the training plan.
  - **Adapter reuse:** before launching a new fine-tuning run, teams must verify whether an existing
    adapter trained on a similar task can be reused or extended, to avoid redundant compute spend.

### `AI-GUI-07` Agent Runtime

*Capabilities: agent management*

> **Positioning:** This section governs the **agent level** – the design and runtime behaviour of an
> individual autonomous unit within a pipeline. It covers what an agent is allowed to know and do,
> how its execution is wrapped and constrained, how it communicates with other agents and tools, and
> how it defends itself against adversarial inputs. Workflow-level controls (guardrails, execution
> budgets, HITL, orchestration patterns) are defined in AI-GUI-03 and apply to all agents by
> inheritance; they are not repeated here.

**`AI-GUI-07A`** - Experiment

- **Contextual scoping:** Agents must be provided with the minimum data context required for the
  immediate task. Over-provisioning context increases the risk of "lost-in-the-middle" reasoning
  errors and unauthorized data exposure. The agent's context at each step must be explicitly
  constructed, not accumulated by default.
- **Capability transparency:** Systems must explicitly document and log when an agent holds "Write"
  permissions or the ability to execute environment-altering commands (e.g., CLI calls, API
  mutations, file writes). Read-only and write-capable agents must be clearly differentiated in the
  capability inventory.
- **Multi-agent topology selection:** When the use case involves more than one agent, the
  coordination topology must be chosen and documented:
  - **Single agent:** one model handles the full task - suited for simple, bounded use cases.
  - **Supervisor:** an orchestrator agent delegates to specialized sub-agents and consolidates
    results; the supervisor owns the task decomposition and the final output.
  - **Handoff:** an agent transfers full control to another agent when its scope is exceeded (e.g.,
    escalation to a domain-expert agent or a human); the handoff event must be logged with the
    reason and the receiving agent's identity.
  - **Plan & Execute:** a planner agent generates a structured task list; executor agents run each
    step independently; the planner does not participate in execution. The chosen topology must be
    reflected in the architecture diagram submitted at the experiment gate.

**`AI-GUI-07B`** - MVP

- **Agent execution harness:** Every agent deployed in production must operate within a structured
  execution harness - a runtime wrapper that enforces operational constraints independently of the
  agent's own logic. The harness is the boundary between the agent and the rest of the system. It
  must be implemented at a minimum:
  - **Run-loop control:** explicit iteration cap and timeout enforced at the harness level,
    consuming the session budgets defined in AI-GUI-03B. The agent's internal stopping criteria are
    advisory; the harness always has final authority.
  - **Tool dispatch and result injection:** the harness - not the agent - owns the tool invocation
    lifecycle: validate tool call schemas, execute tools in the appropriate security context, and
    re-inject results into the conversation context. Agents must not call tools directly.
  - **Structured error boundary:** any tool failure, schema violation, or timeout must be caught and
    surfaced by the harness as a typed error. Errors must never be silently swallowed or passed raw
    to the LLM.
  - **Observability emission:** the harness must emit a structured OTel span at each step (tool
    call, model call, state transition) as defined in AI-GUI-39B. Observability is a harness
    responsibility, not an agent responsibility.
  - **Harness/agent separation of concerns:** business logic and stopping criteria belong to the
    agent; resource limits, security controls, and observability belong to the harness. These must
    not be conflated in the implementation.
- **Inter-agent and agent-to-tool communication:** All communication between agents, and between an
  agent and its tools, must use standardized, schema-driven interfaces:
  - **Agent-to-tool:** OpenAPI-typed schemas or MCP-compatible tool definitions (see tool use policy
    in AI-GUI-03A). Untyped or free-form interfaces are prohibited.
  - **Agent-to-agent:** Model Context Protocol (MCP) or Agent-to-Agent (A2A) protocol. Direct
    in-process function calls between agents that bypass schema validation are prohibited in
    production.
  - Every inter-agent message must carry the originating session ID to preserve trace continuity
    across agent boundaries (see AI-GUI-39B trace propagation).
- **Code execution sandboxing:** When an agent is permitted to execute code (e.g., Python
  interpreter, bash), execution must be confined to an isolated sandbox (e.g., E2B, Modal, or
  equivalent container-based runtime). Direct execution on host infrastructure is prohibited. The
  sandbox must enforce:
  - No access to the host filesystem outside a designated working directory.
  - No outbound network access unless explicitly whitelisted per use case.
  - A hard execution timeout enforced at the sandbox level, independent of the harness timeout.
- **PII and data minimization:** Agents must not log, store, or forward Personally Identifiable
  Information unless explicitly required by the use case and covered by a Data Protection Impact
  Assessment (DPIA). PII detection (e.g., Presidio, Google DLP) must be integrated in the agent's
  output pipeline before any persistence or forwarding step.

**`AI-GUI-07C`** - Scale

- **Prompt injection defence at the harness boundary:** At scale, the harness must implement an
  independent content inspection layer on all tool results before re-injection into the agent's
  context. Malicious instructions embedded in tool outputs (web pages, documents, API responses,
  database records) must be detected and neutralized at the harness boundary. Delegating this
  defense to the LLM's own judgment is prohibited – the model is the attack surface, not the defense
  layer.
  - The inspection layer must apply pattern-based detection (known injection signatures) and a
    model-based classifier for novel patterns.
  - Flagged content must be quarantined and logged; the agent must receive a sanitized, structured
    representation of the tool result rather than the raw payload.
  - Injection detection events must be surfaced in the observability backend as a dedicated span
    event and included in the guardrail violation metric defined in AI-GUI-39C.
- **MCP server governance:** Every MCP server exposed by the platform must be registered in a
  central catalog with: server identifier, schema version, owner, access scope, SLA, and
  last-reviewed date. Unregistered MCP servers must not be accessible to production agents. The
  catalog must be queryable by the platform and security teams and reviewed at least quarterly.
- **Failure integrity:** In the event of a tool or API failure, agents must report the specific
  typed error, halt gracefully, and never silently produce a partial or hallucinated result as if it
  were complete. Partial completions must be explicitly labelled as such in the structured output
  returned to the orchestration layer.
- **Escalation thresholds:** If an agent's reasoning produces repeated tool failures or reaches its
  iteration cap without a resolution, the harness must pause execution and escalate to a human
  supervisor via the HITL mechanism defined in AI-GUI-03B. The escalation payload must include a
  structured summary of the failed state: last action attempted, error received, steps consumed, and
  token budget remaining.

### `AI-GUI-08` Evaluation

*Capabilities: model monitoring*

**`AI-GUI-08A`** - Experiment

- **Testing:** Functional validation must be performed to ensure the model's logic remains reliable
  and resilient before moving to User Acceptance Testing (UAT).
- **Performance metric:** Performance indicators must be co-defined by the technical team and User
  Researchers. Priority must be given to "Direct Metrics" that isolate the model's specific
  performance (e.g., BLEU, ROUGE, faithfulness, answer relevance) as opposed to "Proximate Business
  Metrics" (e.g., total sales or plant throughput) which are susceptible to external environmental
  noise and confounding variables.
- **LLM-as-judge:** For generative outputs where ground truth is unavailable or expensive to label,
  an LLM-as-judge evaluation methodology (e.g., using a stronger model to score outputs on a rubric)
  must be documented and validated for bias before adoption.
- **Responsible AI self-assessment:** At the start of every experiment, the team must complete a
  lightweight Responsible AI self-assessment covering:
  - (a) potential for biased or discriminatory outputs,
  - (b) risk of misuse or dual-use scenarios,
  - (c) user population vulnerability (e.g., systems interacting with operators in safety-critical
    environments)
  - (d) preliminary EU AI Act risk tier. This assessment must be appended to the experiment
    documentation and reviewed at the experiment Go/NoGo gate.

**`AI-GUI-08B`** - MVP

- **Collecting feedback:** Basic feedback mechanisms must be designed to allow users to report
  incidents and data quality issues (e.g., thumbs up/down, free-text correction), enabling rapid
  handling and adjustment of the system based on real-world context changes. Feedback must be stored
  and linked to the originating model version and prompt version.
- **RAG evaluation:** For Retrieval-Augmented Generation systems, retrieval quality must be
  evaluated independently from generation quality using dedicated frameworks (e.g., RAGAS, DeepEval)
  covering metrics such as: context precision, context recall, faithfulness, and answer relevance.
- **Red teaming:** Before MVP release, the system must undergo a structured red teaming session - a
  systematic attempt to elicit unsafe, biased, or off-topic outputs. Results must be documented and
  remediation tracked. Automated adversarial probing tools (e.g., PyRIT, Garak) should be used to
  complement manual testing.

**`AI-GUI-08C`** - Scale

- See **Validation Relevance Review** and **Drift & Accuracy Monitoring** in AI-GUI-06C.
- **Continuous evaluation pipeline:** Automated evaluation runs must be triggered on every model or
  prompt update, comparing the new version against the previous baseline on a held-out golden
  dataset. Regressions must block deployment.

### `AI-GUI-30` Knowledge Source Readiness

*Capabilities: KB/RAG, data governance, responsible AI*

![](images/knowledge_source_readiness.png)

> **Positioning:** This section must be satisfied before any knowledge source is ingested into a RAG
> pipeline (AI-GUI-31). It defines the data maturity prerequisites that determine whether a source
> is eligible for ingestion at each project phase.

**`AI-GUI-30A`** - Experiment

- **Source qualification:** Before ingesting any document corpus into a RAG pipeline, each source
  system must be assessed against the following minimum eligibility criteria:

  - **Programmatic accessibility:** the source must expose a stable, authenticated API or connector
    (e.g., SharePoint Graph API, Confluence REST API, GCS bucket with IAM) that can be queried
    incrementally. Sources accessible only via manual export or scraping are ineligible for
    production ingestion.
  - **Ownership:** an identified data domain owner must be on record for each source. Ownerless
    sources must not be ingested; their inclusion must be escalated to the data governance team.
  - **Canonical source identification:** when the same document exists in multiple systems or
    versions, the authoritative source must be designated. Ingesting multiple versions of the same
    content without deduplication produces contradictory knowledge and degrades RAG accuracy.
  - **Language coverage:** the languages present in the corpus must be inventoried and documented.
    Multilingual corpora require per-language embedding strategies and chunking validation; a
    single-language assumption must be explicitly justified.

- **Metadata baseline assessment:** At the experiment phase, assess what metadata is natively
  present in the source. For each candidate source, document:

  - Which fields are **systematically populated** (reliable for filtering) vs. **sporadically
    populated** (unreliable) vs. **absent** (must be inferred or rejected).
  - The **coverage rate** of each metadata field across the corpus (e.g., "confidentiality level is
    populated on 40% of documents").
  - The **inference strategy** for missing fields: automatic extraction (NLP, rule-based), default
    value assignment, or rejection from the index. The chosen strategy must be documented and its
    accuracy validated on a sample before ingestion.

- **Confidentiality baseline:** Every source corpus must be assigned a **default confidentiality
  level** applied to any document whose classification cannot be reliably determined. The default
  must be conservative (at minimum `internal`; `restricted` where the corpus is known to contain
  sensitive content). This default must be validated by the data domain owner before ingestion
  begins. **`AI-GUI-30B`** - MVP

- **Mandatory metadata schema:** All documents ingested into a production knowledge base must carry
  the following metadata fields, either natively extracted or enriched during the ingestion
  pipeline. Missing mandatory fields must block ingestion with a structured error; they must never
  be silently defaulted without logging:

  | Field                   | Description                                                                                         | Source                                         |
  | ----------------------- | --------------------------------------------------------------------------------------------------- | ---------------------------------------------- |
  | `source_system`         | Identifier of the originating system (e.g., `sharepoint`, `confluence`)                             | Ingestion pipeline                             |
  | `document_id`           | Stable, unique identifier in the source system                                                      | Source system                                  |
  | `document_type`         | Controlled vocabulary: `procedure`, `specification`, `contract`, `report`, `faq`, `policy`, `other` | Source metadata or classifier                  |
  | `domain`                | Business or functional domain (e.g., `HSE`, `procurement`, `engineering`)                           | Source metadata or classifier                  |
  | `language`              | ISO 639-1 language code (e.g., `en`, `fr`)                                                          | Detected or declared                           |
  | `confidentiality_level` | Classification label: `public`, `internal`, `confidential`, `restricted`                            | Source metadata or classifier (see AI-GUI-35B) |
  | `owner_id`              | Identifier of the responsible team or individual                                                    | Source metadata                                |
  | `created_at`            | Document creation timestamp (ISO 8601)                                                              | Source system                                  |
  | `last_modified_at`      | Last modification timestamp (ISO 8601)                                                              | Source system                                  |
  | `valid_until`           | Expiry or scheduled review date, if applicable                                                      | Source metadata or governance policy           |
  | `acl_ref`               | Reference to the ACL policy applicable to this document (see AI-GUI-30B ACL model)                  | Ingestion pipeline                             |

- **ACL model at document level:** Before production ingestion, a formal ACL model must be defined
  and documented for each source:

  - **Permission representation:** ACLs must be represented as a list of `(principal, permission)`
    pairs, where `principal` is a user identity, group, or role resolvable via the Group's identity
    provider (e.g., Active Directory group DN, Google Workspace group email).
  - **Inheritance model:** whether chunk-level ACLs are inherited from the parent document or can be
    overridden at the chunk level must be explicitly documented. Inheritance is the default;
    chunk-level overrides are permitted only when the source system supports section-level
    permissions natively.
  - **ACL snapshot at ingestion time:** the ACL state of each document must be captured and stored
    alongside the chunk at ingestion time, not reconstructed at query time. This snapshot becomes
    the enforcement reference until the next synchronization cycle.
  - **Synchronization frequency:** the ACL synchronization interval must be defined per source and
    proportional to the sensitivity of the data. For `restricted` sources, synchronization must
    occur at least every 4 hours. For `confidential` sources, at least every 24 hours.

- **Content freshness policy:** A freshness policy must be defined per document type and documented
  before MVP release:

  - Documents whose `last_modified_at` or `valid_until` fields indicate staleness must be flagged
    and either re-ingested or removed from the index. Stale content must not be silently retained.
  - **Freshness thresholds** (example; to be calibrated per domain): safety procedures → 90 days,
    technical specifications → 180 days, general policies → 365 days.
  - An automated staleness detection job must run on a defined schedule and produce a report
    surfaced in the observability dashboard (see AI-GUI-32B).

- **Deduplication policy:** The ingestion pipeline must implement document-level deduplication
  before chunking:

  - **Exact deduplication:** identical content hashes (SHA-256 of normalized text) must produce a
    single indexed entry, regardless of how many source locations the document appears in.
  - **Near-duplicate detection:** documents with cosine similarity above a configurable threshold
    (default: 0.97 on document-level embeddings) must be flagged for human review before ingestion.
    Automatic deduplication of near-duplicates is prohibited without human validation, as minor
    differences may be intentional.
  - The **canonical document** among duplicates must be designated (typically the most recently
    modified version in the authoritative source) and its `document_id` recorded as the reference
    for all derived chunks. **`AI-GUI-30C`** - Scale

- **Source catalog:** At scale, all ingested sources must be registered in a central knowledge
  source catalog (distinct from the vector index) tracking: source identifier, owner, ingestion
  frequency, last successful sync timestamp, document count, ACL model type, confidentiality
  distribution, and freshness SLA compliance rate. The catalog must be queryable and exposed to
  platform and governance teams.

- **Ingestion pipeline observability:** The ingestion pipeline must emit structured metrics to the
  observability backend (see AI-GUI-32) including: documents processed / rejected / skipped per run,
  metadata coverage rates per field, ACL sync lag per source, deduplication rate, and staleness flag
  rate. Rejection rates above a configurable threshold must trigger automated alerts to the owning
  team.

- **Corpus drift detection:** As source corpora evolve, the distribution of document types,
  languages, domains, and confidentiality levels may shift. At scale, automated corpus profiling
  must detect significant distribution changes (e.g., a new document type appearing, a language
  proportion shifting by more than 10%) and notify the RAG pipeline owner. Such shifts may require
  re-evaluation of chunking strategy, embedding model, or retrieval configuration (see AI-GUI-31C).

- **Source offboarding:** When a source system is decommissioned or a data domain is withdrawn from
  the knowledge base, a formal offboarding procedure must be executed: all chunks derived from that
  source must be deleted from the index, ACL references must be cleaned up, and the offboarding must
  be logged in the source catalog with a timestamp and rationale.

### `AI-GUI-31` Knowledge & Retrieval

*Capabilities: KB/RAG, vector database, genAI XP*

**`AI-GUI-31A`** - Experiment

- **RAG baseline:** For use cases requiring grounding on proprietary documents or structured
  knowledge, Retrieval-Augmented Generation (RAG) is the default pattern before considering
  fine-tuning. The retrieval pipeline must be versioned and evaluated independently from the
  generation step.
- **Chunking strategy:** Documents must be split into semantically coherent chunks. The chunking
  method (fixed-size, recursive, semantic, or document-structure-aware) must be chosen and
  documented based on document type. Chunk size and overlap must be tuned and recorded as
  hyperparameters.
- **Embedding model:** The embedding model used to encode chunks must be explicitly pinned (model
  name + version). Switching embedding models requires full index re-generation.
- **Vector database:** A Group-approved vector store must be used (e.g., Vertex AI Vector Search,
  pgvector, Weaviate). The choice must be justified based on scale, latency requirements, and
  filtering needs.

**`AI-GUI-31B`** - MVP

- **Hybrid search:** Production retrieval must combine dense vector search (semantic similarity)
  with sparse keyword search (BM25 or equivalent) to improve recall on exact-match and rare-term
  queries.
- **Reranking:** A reranker (cross-encoder or LLM-based) must be applied after initial retrieval to
  improve precision before passing context to the generation model. The top-K retrieval and top-N
  reranking values must be documented and tuned.
- **Metadata filtering:** Chunks must be enriched with structured metadata (e.g., source, date,
  document type, confidentiality level) to enable pre-filtering that restricts retrieval to
  documents the user is authorized to access.
- **Semantic cache:** For high-traffic deployments, a semantic cache must be implemented to return
  stored responses for semantically equivalent queries, reducing latency and token costs.
- **ACL propagation chain:** The end-to-end ACL enforcement chain must be explicitly designed,
  documented, and tested before production release:
  1. **Source capture:** at ingestion, the pipeline queries the source system's permission API and
     encodes the ACL snapshot on each chunk (as defined in AI-GUI-30B).
  1. **Storage:** the vector store must support metadata filtering on ACL fields. The chosen store
     must be validated for its ability to enforce principal-based pre-filtering at query time
     (verifying both correctness and query-time performance impact).
  1. **Query-time enforcement:** when a user query is issued, the retrieval layer must inject the
     calling user's resolved identity and group memberships as a mandatory pre-filter before vector
     similarity search. Post-generation filtering is **not** a valid substitute - a document must
     never enter the LLM context if the user is not authorized to access it.
  1. **Permission change propagation:** a delta synchronization job must detect ACL changes in the
     source (permission additions and removals) and update the corresponding chunks in the index
     within the synchronization window defined in AI-GUI-30B. Documents whose permissions have been
     tightened must be updated **before** the next query cycle; documents whose permissions have
     been broadened may be updated within the standard sync window.
  1. **Document deletion propagation:** when a document is deleted or retracted in the source, all
     derived chunks must be removed from the index within one synchronization cycle. Orphaned chunks
     from deleted documents constitute both a data quality and a confidentiality risk.
- **Partial access behavior:** The behavior of the RAG system when the most relevant chunks are
  outside the user's access scope must be explicitly defined and tested:
  - **Transparent silence:** the system responds based solely on accessible chunks, without
    disclosing the existence of inaccessible content. Suitable for most internal use cases.
  - **Informed silence:** the system indicates that relevant information exists but is not
    accessible to the user, and provides a path to request access. Suitable where awareness of
    restricted content is operationally important.
  - The chosen behavior must be documented in the system's data protection impact assessment (DPIA)
    and validated with the data domain owner.
- **Metadata taxonomy governance:** The metadata vocabulary used for filtering (document type,
  domain, confidentiality level) must be governed as a shared artifact:
  - Controlled vocabularies must be stored in a version-controlled schema registry, not hardcoded in
    pipeline configuration.
  - Changes to controlled vocabularies (adding, renaming, or deprecating values) must go through a
    change review, as they may require re-tagging existing chunks.
  - Each vocabulary value must have a documented definition and an owner. Ambiguous or overlapping
    values produce inconsistent tagging and degrade filter precision.

**`AI-GUI-31C`** - Scale

- **Retrieval evaluation:** Retrieval quality must be continuously monitored using metrics such as
  Mean Reciprocal Rank (MRR), Normalized Discounted Cumulative Gain (NDCG), and hit rate on a
  curated question-answer golden set.
- **Index versioning & lifecycle:** Index builds must be versioned and reproducible. Automated
  pipelines must handle incremental updates (new document ingestion, document deletion) without
  requiring full re-indexing.
- **Multi-vector & multi-index strategies:** For heterogeneous corpora, specialized indexes (by
  document type, language, or domain) with an intelligent router must be preferred over a single
  monolithic index.
- **Retrieval fairness audit:** At scale, access-controlled retrieval can produce systematically
  unequal information access across user groups, not due to intentional design but due to ACL
  distribution imbalances in the corpus. A periodic retrieval fairness audit must assess whether
  certain user populations (by role, geography, or organizational unit) are structurally
  disadvantaged by corpus coverage gaps or ACL clustering. Findings must be reported to the data
  governance team.
- **Cross-index consistency:** When multi-index strategies are deployed (AI-GUI-31C), ACL
  enforcement must be consistent across all indexes. A query router that bypasses ACL filtering for
  a subset of indexes constitutes a confidentiality breach. ACL enforcement must be implemented at
  the router level, not assumed to be enforced independently by each index.

### `AI-GUI-32` AI Observability & Feedback Loop

*Capabilities: model monitoring, observability*

**`AI-GUI-32A`** - Experiment

- **LLM tracing:** Every model call must emit a structured trace capturing: model name, version,
  prompt tokens, completion tokens, latency, and cost estimate. Traces must be queryable (e.g., via
  LangSmith, Vertex AI Tracing, or OpenTelemetry-compatible backend).
- **Baseline metrics:** From the first experiment, track the following LLM-specific metrics:
  - **TTFT** (Time To First Token): perceived responsiveness
  - **Total latency** (end-to-end response time)
  - **Token usage** (input/output per call and cumulative)
  - **Cost per call** and cumulative cost

**`AI-GUI-32B`** - MVP

- **User feedback capture:** Explicit user feedback (thumbs up/down, corrections, escalations) must
  be captured, stored, and linked to the exact model version, prompt version, and retrieved context
  (for RAG systems). Feedback must feed a structured improvement backlog.
- **LLM-specific dashboards:** Monitoring dashboards must surface AI-specific signals in addition to
  standard infra metrics: output quality scores, hallucination rate (if measurable), refusal rate,
  token cost trends, and cache hit rate.
- **Anomaly detection:** Automated alerts must fire when: latency exceeds SLO thresholds, token cost
  spikes abnormally, refusal rate increases significantly, or output quality scores drop below a
  defined baseline.

**`AI-GUI-32C`** - Scale

- **Model lifecycle automation:** The observability layer must feed automated model lifecycle
  decisions:
  - **Shadow mode:** route a subset of requests to a new model version in read-only mode and compare
    outputs to the production model before promoting.
  - **Canary rollout:** gradually shift live traffic to the new version (e.g., 5% → 25% → 100%) with
    automated rollback if quality metrics degrade.
  - **Retraining triggers:** drift signals (data drift, concept drift, quality score degradation)
    must automatically open a retraining ticket or trigger a retraining pipeline.
- **Long-term audit trail:** All model inputs, outputs, and decisions must be retained in immutable
  storage for the duration required by compliance obligations, with the model version, user identity
  (pseudonymized), and timestamp recorded for each entry.

### Security

The DICP framework - **Disponibilité (Availability), Intégrité (Integrity), Confidentialité
(Confidentiality), Preuve (Traceability)** - is the information security classification framework
recommended by ANSSI and aligned with ISO 27001. Its application to AI systems introduces structural
tensions absent from classical information systems: availability becomes qualitative, integrity
cannot always be verified by checksum, confidentiality risks may be inherent to the model itself,
and proof of a decision requires archiving the full execution context.

#### `AI-GUI-33` AI Availability

*Capabilities: model monitoring, orchestration*

**`AI-GUI-33A`** - Experiment

- **Third-party inference SLA:** When relying on external model APIs (e.g., Vertex AI, Azure
  OpenAI), document the provider's SLA and assess the impact of downtime or throttling on the use
  case. API-dependent availability is outside the team's control and must be factored into the risk
  assessment.
- **Functional availability baseline:** Define what "available" means for the use case beyond
  uptime: acceptable latency thresholds, minimum output quality, and quota limits must be documented
  as functional availability criteria.

**`AI-GUI-33B`** - MVP

- **Fallback strategy:** Production systems must implement a documented fallback strategy for
  inference endpoint failures: degraded mode (simpler local model), graceful error messaging, or
  human escalation. Silent failure is prohibited.
- **Functional drift detection:** Monitoring must include output quality metrics (see AI-GUI-32) in
  addition to infrastructure uptime probes. A model that is technically "up" but whose response
  quality has degraded constitutes a functional availability failure.

**`AI-GUI-33C`** - Scale

- **Multi-region / multi-provider resilience:** High-criticality inference workloads must define a
  provider redundancy strategy (active-passive or active-active) to avoid single-provider
  dependency. Contractual SLAs must be backed by circuit-breaker patterns in the serving layer.
- **Capacity planning:** Token quotas, request throughput limits, and cold-start latency must be
  load-tested before scale rollout. Quota exhaustion scenarios must be covered by automated alerting
  and backpressure mechanisms.

#### `AI-GUI-34` AI Integrity

*Capabilities: model versioning, model repository, responsible AI*

**`AI-GUI-34A`** - Experiment

- **Training data integrity:** The provenance and integrity of training datasets must be documented.
  Any known or suspected corruption, bias, or poisoning risk must be explicitly disclosed (see
  AI-GUI-06A Bias and Limitation Disclosure).
- **Model artifact signing:** Model weights, LoRA adapters, and checkpoints must be hashed (SHA-256
  minimum) and the hash stored alongside the artifact in the model registry. Silent substitution of
  model weights constitutes an AI supply chain attack.

**`AI-GUI-34B`** - MVP

- **Output validation guardrails:** Model outputs must pass through validation guardrails (e.g.,
  NeMo Guardrails, Llama Guard, or equivalent) before being surfaced to users or downstream systems.
  Outputs that fail validation must be blocked and logged, not silently degraded.
- **Environment separation:** Training and serving environments must be strictly isolated. A model
  artifact promoted to production must be immutable - no in-place modification of weights or
  configuration is permitted post-promotion.

**`AI-GUI-34C`** - Scale

- **Adversarial robustness testing:** Before scale deployment, models must undergo structured
  adversarial input testing (data poisoning simulation, prompt injection, boundary inputs) to assess
  integrity under attack conditions. Results must be documented and remediation tracked.
- **Continuous artifact integrity checks:** The CI/CD pipeline must verify artifact hashes at each
  promotion stage (Staging → Production). Any hash mismatch must block deployment and trigger an
  incident.

#### `AI-GUI-35` AI Confidentiality

*Capabilities: responsible AI, genAI XP*

**`AI-GUI-35A`** - Experiment

- **Training data anonymization:** Models must not be trained on raw PII or confidential data unless
  a Data Protection Impact Assessment (DPIA) has been completed. Differential privacy or
  anonymization techniques must be applied where required.
- **Prompt confidentiality:** System prompts must be treated as confidential artifacts. They must
  not be logged in plain text in shared observability tools, and access must be restricted to
  authorized team members.
- **Automated document classification pipeline:** When source documents do not carry a reliable
  confidentiality classification, an automated classification pipeline must be designed and
  validated before ingestion:
  - **Classifier approach:** a purpose-trained classifier (fine-tuned on the Group's classification
    taxonomy) is preferred over prompting a general-purpose LLM for classification, due to
    consistency, auditability, and cost. Where an LLM is used, the prompt and scoring rubric must be
    versioned and validated against a labeled sample.
  - **Confidence threshold:** the classifier must output a confidence score. Documents below a
    configurable confidence threshold (default: 0.85) must not be automatically classified. They
    must be routed to one of the following: (a) assigned the conservative default defined in
    AI-GUI-30A, (b) queued for manual review, or (c) rejected from ingestion with a structured log
    entry. The chosen fallback behavior must be documented.
  - **Human-in-the-loop validation:** before production, the classifier must be validated on a
    labeled holdout sample drawn from the actual target corpus (not a generic benchmark). Precision
    and recall must be reported per classification level. False negatives (content classified at a
    lower sensitivity than warranted) are the critical failure mode and must be tracked separately.
  - **Classification audit trail:** every automated classification decision must be logged with:
    document identifier, assigned label, confidence score, classifier version, and timestamp. This
    log must be queryable to support periodic accuracy reviews and to investigate misclassification
    incidents.
  - **Periodic re-validation:** the classifier must be re-evaluated against a refreshed labeled
    sample at least annually, or whenever the corpus distribution shifts significantly (see
    AI-GUI-30C corpus drift detection). Accuracy degradation above a defined threshold must trigger
    retraining before the next ingestion cycle.

**`AI-GUI-35B`** - MVP

- **RAG access control at chunk level:** In RAG architectures, access control must be enforced at
  the chunk/document level, not only at the application layer. A user must only retrieve chunks they
  are authorized to access based on their identity and confidentiality classification (see
  AI-GUI-31B Metadata filtering).
- **Tenant isolation:** In multi-user or multi-tenant inference deployments, prompt context
  (including conversation history and retrieved documents) must be strictly isolated between
  tenants. Cross-tenant context leakage must be tested before production release.
- **Prompt injection defense:** Systems must implement input sanitization and prompt injection
  detection to prevent users from extracting system prompts or overriding model instructions via
  crafted inputs.
- **Confidentiality-aware retrieval testing:** Before MVP release, the ACL enforcement chain (as
  defined in AI-GUI-31B) must be validated through structured access control testing:
  - **Positive tests:** users with legitimate access must successfully retrieve authorized content.
  - **Negative tests:** users without access must receive no content derived from restricted
    documents, including in indirect form (e.g., a summary that paraphrases restricted content
    without attribution).
  - **Permission boundary tests:** users at the edge of a permission group (e.g., a user who was
    recently removed from an access group) must be tested to verify that ACL synchronization has
    taken effect within the defined window.
  - **Cross-tenant isolation tests:** in multi-tenant deployments, queries from one tenant must
    return no content belonging to another tenant, even for semantically similar queries.
  - Test results must be documented and retained as part of the security validation evidence
    required for the TADA gate.

**`AI-GUI-35C`** - Scale

- **Membership inference risk assessment:** For models fine-tuned on proprietary or sensitive
  datasets, a membership inference risk assessment must be conducted to evaluate the risk of data
  exfiltration via model querying. Mitigations (output filtering, query rate limiting) must be
  documented.
- **Confidentiality-aware output routing:** If a response is derived from confidential or restricted
  data, the serving layer must tag the output with the corresponding confidentiality level and
  enforce downstream handling rules (see AI-GUI-29C High-Sensitivity Alerts).

#### `AI-GUI-36` AI Traceability

*Capabilities: model monitoring, observability*

**`AI-GUI-36A`** - Experiment

- **Inference context logging:** Every model call must log the exact execution context required for
  auditability: model name and version, prompt hash or version, temperature and sampling parameters,
  input token count, and timestamp (see AI-GUI-32A LLM tracing). Logging of raw inputs/outputs must
  comply with the applicable data confidentiality level.
- **Non-determinism disclosure:** The non-deterministic nature of LLM outputs (at temperature 0)
  must be documented in the system's risk assessment. Where reproducibility is a compliance
  requirement, the temperature must be set to 0 and the random seed pinned.

**`AI-GUI-36B`** - MVP

- **Decision auditability:** For any AI-assisted decision that may affect a user or business
  outcome, the system must be able to reconstruct the full decision context: model version, prompt
  version, retrieved documents (if RAG), and the output produced. This audit trail must be queryable
  and retained for the duration required by the applicable compliance framework.
- **Explainability for high-risk decisions:** Where AI outputs inform decisions classified as
  high-risk under the EU AI Act or internal governance frameworks, the system must expose an
  explainability mechanism (attention maps, SHAP values, chain-of-thought trace, or LLM-as-judge
  scoring) to support human review.

**`AI-GUI-36C`** - Scale

- **Immutable audit log:** All model inputs, outputs, and decisions must be stored in immutable,
  append-only storage (e.g., GCS with object versioning and retention lock, or equivalent). The log
  must include model version, user identity (pseudonymized), timestamp, and confidentiality
  classification for each entry.
- **DPIA trigger:** Any AI processing involving profiling, automated decision-making, or sensitive
  personal data must systematically trigger a Data Protection Impact Assessment (DPIA / AIPD). The
  DPIA must be reviewed whenever the model, data sources, or use case scope change materially.
- **AI Act compliance mapping:** For systems in scope of the EU AI Act, a compliance mapping must
  document the risk classification, required conformity assessment, and technical controls in place
  for each of the DICP criteria.
- **EU AI Act compliance mapping (expanded):** For systems classified as high-risk under the EU AI
  Act, a full conformity assessment must document: risk classification rationale, required technical
  documentation (Article 11), accuracy and robustness test results, human oversight measures
  implemented, and the post-market monitoring plan. This mapping must be reviewed at each phase gate
  and updated whenever the model, data sources, or use case scope change materially. The compliance
  mapping must be registered with the designated AI Act compliance owner within the D&IT governance
  structure.
- **User contestability log:** For any AI-assisted decision that affects an individual employee or
  third party, the system must maintain a queryable log enabling that individual to request a
  review. The log must record: decision type, model version, timestamp, and the human contact point
  responsible for the review. This is a GDPR Article 22 obligation for automated decisions and an EU
  AI Act requirement for high-risk systems.

### `AI-GUI-29` User Experience & Documentation

*Capabilities: exposition*

**`AI-GUI-29A`** - Experiment

- **Mandatory Self-Identification:** Interfaces must explicitly disclose their non-human nature at
  the initiation of every session. Systems must avoid simulating human emotions or "sentience" that
  could lead to over-reliance or misplaced trust by the employee.
- **Contextual Citation & Source Grounding:** Content-based generated output must provide granular,
  inline citations to the original source material. Cited documents should be accessible to the user
  based on their existing access rights, or provide a clear path to request access.
- **Session & Authentication:** Every chatbot session must be authenticated (SSO/JWT) and tied to a
  user identity. Anonymous sessions are prohibited for any use case involving Group data.

**`AI-GUI-29B`** - MVP

- **Asynchronous Communication (SSE):** During long-running inference tasks, responses should be
  delivered via Server-Sent Events (SSE) or equivalent streaming protocols. This provides immediate
  visual feedback and prevents the perception of system failure.
- **Cognitive "Thinking Trace":** For complex reasoning, the interface should provide an expandable
  "thinking trace" (Chain-of-Thought). This allows users to understand the logic, sources, and
  limitations of the output before it is finalized.
- **Confidence & uncertainty signals:** When the model's output is based on low-confidence retrieval
  or reasoning, the interface must surface an explicit uncertainty indicator rather than presenting
  the output as definitive.

**`AI-GUI-29C`** - Scale

- **High-Sensitivity Alerts:** If a response is derived from "confidential secret" level data, the
  interface must display a prominent warning to inform the user of their specific responsibilities
  regarding the handling and further distribution of that output.
- **Artifact & canvas outputs:** When the chatbot generates structured artifacts (code, documents,
  plans), these must be presented in a dedicated artifact/canvas panel, clearly distinguished from
  the conversational flow, and exportable with provenance metadata.

### `AI-GUI-37` GenAI Cost Management & FinOps

*Capabilities: model monitoring, observability, orchestration*

**`AI-GUI-37A`** - Experiment

- **Per-use-case cost baseline:** From the first experiment, cost must be treated as a first-class
  metric alongside performance and latency. Each use case must document:

  - Estimated cost per token (input and output separately, based on the selected model's pricing
    tier)
  - Estimated cost per request (average and worst-case, accounting for context size and agentic
    multi-step overhead)
  - Projected monthly cost at target usage volume, used as a Go/NoGo input at the experiment gate
  - Cost must be evaluated as a selection criterion, not as a post-hoc justification. For each
    candidate model, a cost estimate must be produced as part of the selection analysis, enabling a
    cost/quality trade-off comparison before the model is committed. Estimates must be updated
    whenever the selected model or usage pattern changes.

- **Model selection vs. cost arbitrage:** Model selection must explicitly weigh output quality
  against cost based on the criticality of the use case:

  - **High-criticality use cases** (automated decisions, financial outputs, safety-related content):
    justify the use of a frontier model against a cost/quality benchmark.
  - **Medium-criticality use cases** (internal productivity, summarization, classification): prefer
    mid-tier models unless a benchmark demonstrates a meaningful quality gap.
  - **Low-criticality use cases** (drafting aids, search enrichment): default to the smallest model
    that meets the functional acceptance criteria.
  - The chosen model tier and its cost/quality justification must be documented and revisited at
    each phase transition.

- **Model routing strategy:** Where a single workflow involves tasks of varying complexity, a
  routing layer must be designed to assign each subtask to the appropriate model tier rather than
  applying a single model uniformly.

  - Routing decisions must be documented, including the classification logic (e.g., rule-based,
    classifier, LLM-based meta-routing) and the model assigned to each task type.
  - Orchestration tasks (planning, decomposition, judgment) and execution tasks (formatting,
    extraction, classification) must be evaluated separately for model fit.
  - The routing strategy must be revisited at each phase transition alongside the model tier
    justification.

> For instance, on the Anthropic's Claude class models, not all tasks warrant the same model
> capability: and defaulting to the most powerful model universally is both economically inefficient
> and architecturally unsound. A tiered selection framework aligns model cost with task complexity:
>
> - _Haiku_ covers high-volume, low-complexity operations (reformatting, spell-checking, data
>   extraction, short summaries, classification, factual Q&A) where latency and unit cost matter
>   most.
> - _Sonnet_ handles the bulk of professional workloads (writing, analysis, coding, document
>   processing, research, brainstorming) balancing capability and cost at scale.
> - _Opus_ is reserved for tasks requiring deep reasoning, multi-step execution, or strategic
>   judgment (in-depth analysis, complex code, long-horizon tasks, skill authoring) where output
>   quality justifies premium cost.

**`AI-GUI-37B`** - MVP

FinOps intent: The controls in this section aim to optimise the value-to-cost ratio of GenAI
workloads, not to minimise spend in isolation. Cost visibility, attribution, and review processes
exist to inform investment decisions, not to restrict experimentation. Teams should be equipped to
demonstrate value alongside cost, and governance gates should reward well-instrumented use cases
over uninstrumented ones regardless of absolute spend.

- **Response caching policy:** Production systems must implement a documented caching strategy to
  reduce redundant model calls:

  - **Exact cache:** deterministic responses to identical inputs (same prompt hash) must be served
    from cache without a model call. Cache TTL must be defined based on data freshness requirements.
  - **Semantic cache:** for high-traffic workloads, a semantic similarity cache (e.g., GPTCache,
    Redis with vector similarity) must be evaluated and implemented where the hit rate justifies the
    infrastructure overhead. Cache hit rate must be tracked as a KPI in the observability dashboard
    (see AI-GUI-32B). Semantic cache must not be applied to high-criticality use cases (as defined
    in AI-GUI-37A) where response accuracy is functionally binding. For these use cases, only exact
    cache (prompt hash match) is permitted. Semantic cache eligibility must be documented in the use
    case's caching policy.
  - **Cache invalidation** rules must be explicitly defined; stale cache entries serving outdated
    model outputs constitute a functional availability failure (see AI-GUI-33B).

- **Token consumption alerts:** Automated alerts must be configured on token consumption metrics to
  detect cost anomalies early:

  - Alert when a single session exceeds a defined token budget (see `max_token_usage` in
    AI-GUI-03B).
  - Alert when daily or weekly cumulative token spend exceeds a defined threshold per application or
    feature.
  - Alert when average tokens-per-request increases by more than a configurable percentage relative
    to the rolling baseline, which may indicate prompt bloat, context leakage, or agentic loop
    regression.
  - All alerts must be routed to the owning team and visible in the LLM-specific monitoring
    dashboard (see AI-GUI-32B).

- **Cost attribution tagging:** Every model call made in production must be tagged with structured
  metadata enabling cost attribution:

  - Mandatory tags: application name, feature name, environment (dev / staging / prod), user
    identity (pseudonymized), and model version.
  - Tags must be propagated to the observability backend and used to produce per-feature cost
    breakdowns queryable by the owning team.

**`AI-GUI-37C`** - Scale

- **Provider-side prompt caching:** Where the model provider offers native prompt prefix caching
  (e.g., Anthropic's cache_control feature), this must be evaluated and enabled for use cases with
  large, stable system prompts or repeated context blocks. Provider-side caching reduces input token
  cost without additional infrastructure overhead and must be the first caching lever evaluated
  before semantic or exact caching layers.

- **Agentic cost controls:** For agentic workloads where the number of model calls per user request
  is variable and potentially unbounded, per-request cost estimation (as required in AI-GUI-37A)
  must be supplemented by:

  - A hard token budget enforced at the orchestration layer (see max_token_usage in
    [AI-GUI-03B](#AI-GUI-03B)), after which the agent must surface a graceful failure rather than
    continue consuming.
  - Tracking of steps-per-session as a distinct KPI alongside token consumption, to detect loop
    regressions independently of prompt length changes.

- **Internal chargeback:** At scale, AI infrastructure costs must be allocated back to the consuming
  teams and business units through a formal chargeback or showback mechanism:

  - Cost data must be aggregated at the feature and team level using the attribution tags defined in
    AI-GUI-37B.
  - Monthly cost reports must be made available to each team, broken down by model, feature, and
    environment.
  - Chargeback rules (full allocation, showback-only, or shared-pool model) must be defined in
    coordination with Finance and reviewed at least annually.
  - Teams exceeding their allocated budget must trigger a cost review with the platform team before
    scaling further.

- **Cost optimization review:** Teams operating at scale must conduct a quarterly cost optimization
  review covering:

  - **Cache** hit rate and opportunities to expand caching coverage
  - **Model downgrades:** re-evaluating whether a cheaper model now meets quality thresholds
    following model capability improvements
  - **Prompt compression:** auditing system prompt length and conversation history handling for
    unnecessary token consumption
  - **Batch inference:** evaluating whether latency-tolerant workloads can shift from real-time to
    batch inference at a lower cost tier
  - **Findings** and decisions must be documented and tracked in the team's technical backlog.
  - **Value-to-cost ratio:** Each use case must document its current estimated business value (time
    saved, error rate reduction, revenue attribution, or equivalent metric agreed at experiment
    gate) alongside its cost, producing a cost-per-unit-of-value metric. Use cases where this ratio
    has deteriorated since the previous review must be flagged for re-scoping or decommission.
  - **Provider pricing review:** Model provider pricing must be verified against current published
    rates at each quarterly review. Cost baselines and cost/quality justifications documented in
    AI-GUI-37A must be updated if pricing has changed by more than a configurable threshold
    (default: 15%) since the last review. Teams must not carry forward stale cost assumptions across
    quarters.

- **FinOps governance:** Platform-level FinOps governance must be established to maintain visibility
  and control across all GenAI workloads:

  - A central cost dashboard must aggregate spend by team, model provider, and application, updated
    at least daily.
  - Quota limits per team must be enforced at the model access layer (see AI-GUI-04A) to prevent
    uncontrolled spend.
  - Any new use case projecting a monthly AI infrastructure cost above [X]k€ (to be defined by
    Finance and Platform in the TADA governance framework, reviewed annually) must include a FinOps
    review as part of the TADA gate. Until this threshold is formally set, the default is 5k€/month
    per use case. The materiality threshold and its rationale must be documented in the FinOps
    governance charter.

### `AI-GUI-38` Responsible AI Framework

*Capabilities: responsible AI, model monitoring, observability*

**Positioning:** This section defines the overarching Responsible AI governance requirements that
span all other topics. It establishes the minimum due diligence process every AI project must
complete, independent of its technical stack. It translates the principles of the
[AI Charter](https://drive.google.com/file/d/1chi3R5aphGFIuQ2GDCT_3eVlIf4FU3s3/view) into
operational standards aligned with the EU AI Act and the Group's ESG commitments.

> 💡 "Responsible AI" is not a single control - it is a framework of principles ensuring that AI
> systems are developed and operated in a way that is trustworthy, ethical, and legally compliant.
> It is commonly structured around seven pillars:
>
> | Pillar                              | Core question                                                       |
> | ----------------------------------- | ------------------------------------------------------------------- |
> | **Fairness & non-discrimination**   | Does the system treat all populations equitably?                    |
> | **Transparency & explainability**   | Can stakeholders understand why a decision was made?                |
> | **Accountability**                  | Is there a named owner for each decision and failure mode?          |
> | **Safety & robustness**             | Does the system fail predictably and resist adversarial conditions? |
> | **Privacy & data protection**       | Is personal data minimized, protected, and handled lawfully?        |
> | **Human oversight**                 | Are humans kept in control of consequential decisions?              |
> | **Societal & environmental impact** | What is the broader impact on people and the planet?                |
>
> These pillars are now increasingly translated into hard legal obligations - most notably the **EU
> AI Act** (in force since August 2024, with high-risk provisions applying from August 2026) and the
> **GDPR** (Articles 13, 22, and 35 in particular).

______________________________________________________________________

#### **`AI-GUI-38A`** - Experiment

**EU AI Act risk classification:**

Every AI use case must be classified against the EU AI Act risk taxonomy before the experiment gate:

| Risk tier             | Definition                                                                      | Example use cases                                                                      | Required action                                           |
| --------------------- | ------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| **Unacceptable risk** | Practices explicitly prohibited by Article 5                                    | Social scoring, subliminal manipulation, real-time biometric surveillance of employees | **Prohibited - do not proceed**                           |
| **High risk**         | Systems listed in Annex III (employment, safety, critical infrastructure, etc.) | AI-assisted hiring screening, automated safety alerts, industrial process control      | Follow full AI-GUI-38 requirements; mandatory TADA review |
| **Limited risk**      | Systems with transparency obligations only                                      | Chatbots, deepfakes, emotion recognition                                               | Apply AI-GUI-29 transparency standards as minimum         |
| **Minimal risk**      | All other AI                                                                    | Spam filters, recommendation engines, productivity tools                               | Standard DIT-GUXXX requirements apply                     |

The classification must be documented, signed off by the Product Owner and Data Governance team, and
attached to the experiment documentation.

**Responsible AI self-assessment:**

The experiment team must complete a structured self-assessment covering:

- **Bias risk:** what data biases could the model inherit, and which user populations could be
  disproportionately affected?
- **Misuse risk:** could the system be intentionally or accidentally used outside its intended scope
  in a harmful way?
- **Vulnerability of the user population:** are end users in a position of dependency or reduced
  autonomy (e.g., safety-critical operators, non-expert users)?
- **Data lineage ethics:** does the training or retrieval corpus include data collected without
  appropriate consent or under conditions of coercion? The self-assessment is a lightweight artifact
  (1–2 pages) and must be reviewed at the experiment Go/NoGo gate.

**Prohibited use cases:**

The following categories of AI use case are prohibited regardless of technical feasibility, and must
not proceed past the self-assessment stage:

- Real-time biometric identification of employees in workplaces without explicit legal basis and
  individual consent
- Automated scoring of employees' emotional states, political opinions, or personal characteristics
- Systems designed to manipulate user behavior through subliminal or deceptive techniques
- Fully automated disciplinary or termination decisions without human review
- Any use case explicitly flagged as unacceptable risk under the EU AI Act

______________________________________________________________________

#### **`AI-GUI-38B`** - MVP

**Fairness validation before production:**

Before releasing any AI system that produces outputs affecting individuals (decisions,
recommendations, classifications), a fairness validation must be conducted:

- Define the relevant sensitive dimensions for the use case (e.g., geography, language,
  organizational level, job category).
- Compute disaggregated performance metrics (precision, recall, false positive rate) across each
  dimension.
- Identify and document any performance gap exceeding a configurable threshold (default: 10
  percentage points between best- and worst-performing group).
- Gaps above the threshold must be either mitigated before release or formally accepted with
  stakeholder sign-off and a remediation plan committed for the next iteration. **User rights
  implementation:**

For any system making or supporting decisions that affect individuals:

- **Right to information:** users must be informed that a decision was AI-assisted, and have access
  to a plain-language explanation of the main factors.
- **Right to contest:** a documented escalation path must exist, with a named human reviewer, for
  users who wish to challenge an AI-assisted decision. The contestation path must be accessible from
  the interface and logged.
- **Right to human review:** for decisions classified as high-risk under the EU AI Act, automatic
  escalation to human review must be available on request, without requiring the user to justify the
  request. **Responsible AI accountability:**

For every AI system released to MVP:

- A named **AI System Owner** must be designated, responsible for the system's ongoing Responsible
  AI compliance.
- A named **Data Governance contact** must be on record for the underlying data assets.
- The AI System Owner must ensure that the Responsible AI self-assessment (AI-GUI-38A) is reviewed
  and updated at each phase gate.

______________________________________________________________________

#### **`AI-GUI-38C`** - Scale

**Environmental sustainability:**

At scale, AI systems must report on and actively manage their environmental footprint:

- **Carbon accounting:** the inference and training carbon footprint must be estimated using
  provider-supplied data or standard estimation frameworks (e.g., CodeCarbon, ML CO₂ Impact).
  Estimates must be reported alongside financial cost metrics in the FinOps dashboard (see
  AI-GUI-37C).

- **Efficiency mandate (sustainability lens):** model downsizing decisions (AI-GUI-37C) must also be
  evaluated against their carbon reduction impact, not only cost. The quarterly optimization review
  must include a sustainability section.

- **Infrastructure region selection:** when multiple deployment regions offer equivalent latency,
  teams must prefer the region with the lower carbon intensity grid (documented in the platform's
  region selection guide).

- **Training efficiency:** fine-tuning runs and large-scale training jobs must report estimated CO₂
  equivalent alongside compute cost. Runs above a defined threshold (to be set by the platform team)
  must be justified in the training plan. **Ongoing fairness monitoring:**

- Fairness metrics (defined at MVP in AI-GUI-38B) must be included in the continuous evaluation
  pipeline (see AI-GUI-08C) and tracked alongside accuracy metrics.

- Significant fairness regressions - defined as a group performance gap increasing by more than the
  configurable threshold since the last baseline - must block deployment in the same way accuracy
  regressions do.

- A yearly fairness audit report must be produced for all high-risk systems and submitted to the
  Data Governance team. **AI governance at scale:**

- The AI System Owner must conduct a yearly Responsible AI review covering: EU AI Act compliance
  status, fairness audit results, DPIA validity, user contestation log review, and environmental
  footprint report.

- For systems classified as high-risk under the EU AI Act, this review must be presented to the TADA
  governance authority and archived alongside the conformity assessment.

- Any material change to the system (new model version, new data source, significant scope
  extension) must trigger a Responsible AI impact assessment before the change is promoted to
  production.

### `AI-GUI-39` Observability Platform & OpenTelemetry Stack

*Capabilities: model monitoring, observability, orchestration*

> **Positioning:** This section complements AI-GUI-32 (AI Observability & Feedback Loop) by defining
> the technical platform and instrumentation standards for collecting and routing telemetry data.
> While AI-GUI-32 specifies *what* to observe, AI-GUI-39 specifies *how* to instrument and *where*
> to send the signal. OpenTelemetry (OTel) is the Group's mandatory telemetry standard for AI
> systems - it decouples instrumentation from backend, enables vendor portability, and provides
> AI/GenAI-specific semantic conventions now standardized in the OTel specification.

______________________________________________________________________

**`AI-GUI-39A`** - Experiment

- **OpenTelemetry as the instrumentation standard:** All AI/GenAI applications must emit telemetry
  (traces, metrics, logs) using the **OpenTelemetry SDK** for the project's primary language.
  Direct, vendor-specific instrumentation libraries are prohibited as the primary collection
  mechanism; they may only be used as OTel exporters.

- **GenAI semantic conventions:** Traces and spans for model calls must follow the
  [OpenTelemetry GenAI semantic conventions](https://opentelemetry.io/docs/specs/semconv/gen-ai/)
  (`gen_ai.*` attribute namespace). At minimum, the following attributes must be populated on every
  LLM span:

  | Attribute                        | Description                                              |
  | -------------------------------- | -------------------------------------------------------- |
  | `gen_ai.system`                  | Model provider (`vertex_ai`, `anthropic`, `openai`, …)   |
  | `gen_ai.request.model`           | Model name and version                                   |
  | `gen_ai.usage.input_tokens`      | Prompt token count                                       |
  | `gen_ai.usage.output_tokens`     | Completion token count                                   |
  | `gen_ai.operation.name`          | Operation type (`chat`, `text_completion`, `embeddings`) |
  | `gen_ai.response.finish_reasons` | Stop reason(s) returned by the model                     |

- **AI instrumentation framework:** To avoid hand-rolling OTel instrumentation, projects must rely
  on an OTel-native AI observability SDK. Approved options:

  - **[OpenLLMetry](https://github.com/traceloop/openllmetry)** (by Traceloop) - OTel-native,
    auto-instruments LangChain, LlamaIndex, ADK, Vertex AI, Anthropic, and others. **Preferred** for
    Python projects.
  - **[Arize Phoenix](https://phoenix.arize.com/)** - OTel-native, supports LangChain, LlamaIndex,
    ADK; provides a local UI suited to experiment-phase debugging.
  - **[Langfuse](https://langfuse.com/)** - provides an OTel-compatible OTLP endpoint; suitable when
    a managed backend with a built-in LLM dashboard is preferred. The choice must be documented;
    custom instrumentation code is permitted only to supplement, not replace, one of the above.

- **Local backend for experiment:** During the experiment phase, traces may be collected locally
  (e.g., using Arize Phoenix's local server, Jaeger, or an OTLP-compatible collector running in
  Docker) to avoid dependency on a shared production backend. Experiment traces must be retained for
  at least the duration of the experiment phase to support reproducibility.

**`AI-GUI-39B`** - MVP

- **OTel Collector as the central routing layer:** All telemetry (traces, metrics, logs) must be
  routed through an **OpenTelemetry Collector** (`otelcol-contrib`) deployed as a sidecar or
  cluster-level DaemonSet. Applications must export to the collector via OTLP/gRPC or OTLP/HTTP.
  Direct exporter connections from application code to the backend are prohibited in production; the
  collector is the single point of backend routing, sampling, and enrichment.

- **Approved backends:** The following backends are approved for receiving OTel telemetry in
  production. Backend selection must be documented and justified based on the use case's compliance,
  latency, and integration constraints:

  | Backend                                                                          | Signals               | Notes                                                                         |
  | -------------------------------------------------------------------------------- | --------------------- | ----------------------------------------------------------------------------- |
  | **Google Cloud Operations Suite** (Cloud Trace, Cloud Monitoring, Cloud Logging) | Traces, Metrics, Logs | Preferred for workloads hosted on GCP / Vertex AI; native OTel OTLP ingestion |
  | **Grafana Stack** (Tempo + Prometheus/Mimir + Loki)                              | Traces, Metrics, Logs | Preferred for self-hosted or multi-cloud deployments; fully OTel-native       |
  | **Datadog**                                                                      | Traces, Metrics, Logs | Approved if already in use at entity level; OTel-compatible via OTLP ingest   |
  | **Langfuse** (self-hosted)                                                       | Traces (LLM-specific) | Approved as a complementary LLM-specific layer on top of the infra backend    |

Using a backend not on this list requires a platform team review and a documented justification.

- **Trace propagation:** Distributed trace context (`traceparent` / W3C Trace Context) must be
  propagated across all service boundaries - from the API gateway to the orchestration layer,
  through every tool call and sub-agent invocation, down to the model access layer. Broken trace
  chains that prevent end-to-end session reconstruction are a blocking issue before MVP release.

- **Resource attributes:** Every telemetry signal must carry the following OTel resource attributes
  to enable cost attribution and environment filtering (see AI-GUI-37B):

  ```
  service.name            = <application name>
  service.version         = <semantic version>
  deployment.environment  = dev | staging | prod
  ai.usecase.name         = <use case identifier>
  ```

- **Sampling strategy:** A tail-based sampling policy must be configured in the OTel Collector:

  - 100% sampling for error spans and spans with anomalous latency (> 2× baseline P95).
  - Configurable head-based sampling rate for nominal traffic (default: 10% in production; 100% in
    staging).
  - LLM-specific spans (model calls) must always be included in sampled traces, regardless of the
    parent span's sampling decision.

**`AI-GUI-39C`** - Scale

- **GenAI-specific metrics pipeline:** At scale, the following AI-specific metrics must be exported
  as OTel metrics and made available in the monitoring backend:

| Metric name                         | Type          | Description                                              |
| ----------------------------------- | ------------- | -------------------------------------------------------- |
| `gen_ai.client.token.usage`         | Counter       | Cumulative tokens by type (`input`/`output`) and model   |
| `gen_ai.client.operation.duration`  | Histogram     | End-to-end model call latency                            |
| `gen_ai.client.time_to_first_token` | Histogram     | TTFT per model and operation type                        |
| `gen_ai.server.request.active`      | UpDownCounter | In-flight model requests (for quota pressure monitoring) |
| `gen_ai.guardrail.violation`        | Counter       | Guardrail triggers by type (input/output, rule name)     |
| `gen_ai.cache.hit`                  | Counter       | Semantic/exact cache hits vs. misses                     |
| `gen_ai.agent.step.count`           | Histogram     | Steps per agentic session (loop regression indicator)    |

These metrics must feed the dashboards and alert rules defined in AI-GUI-32B/C.

- **OTel Collector hardening:** At scale, the Collector deployment must implement:
  - **Memory ballast and queue limits** to prevent OOM under traffic spikes.
  - **Retry and backpressure exporters** to avoid data loss during backend outages.
  - **Sensitive data scrubbing processor:** a `transform` processor must redact prompt content and
    PII from spans before export to shared backends (see AI-GUI-35A Prompt confidentiality).
  - Collector configuration must be version-controlled, deployed via CI/CD, and reviewed at each
    infrastructure change.
- **Observability-as-code:** Dashboards, alert rules, and sampling policies must be defined as code
  (e.g., Grafana dashboards as JSON/Terraform, Google Cloud Monitoring alert policies via Terraform)
  and stored in the project repository. Ad-hoc UI-only configuration is prohibited in production;
  any manually created alert must be codified within one sprint.
- **Cross-signal correlation:** The observability backend must support correlation across the three
  OTel signal types for a given session:
  - A trace ID must be present in both the structured log entry and the metric exemplar, enabling
    navigation from a latency spike (metric) → root cause span (trace) → full context log in a
    single click.
  - The session ID defined in AI-GUI-03B must be propagated as a span attribute (`session.id`) to
    enable full session reconstruction across all signal types.

## References

- GIO tech guides:
  [[https://tech-guides.apps.airliquide.com/]{.underline}](https://tech-guides.apps.airliquide.com/)
- Bluebook principles:
  [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%5D&searchInAttachments=true)
- Bluebook CDIO:
  [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard)

\[^1\]: Hereafter, when we refer to an AI project, we mean either classical ML or genAI project

\[^2\]: Except for edge cases we know are dependant on the hardware state even when the random seed
is provided (e.g. training on GPU)
