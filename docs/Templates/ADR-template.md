---
title: ADR Template
description: ADR template for documenting architectural decisions in software development
author: D&IT
level: 1
audience: [DIT]
doc-type: internal
status: '{proposed | rejected | accepted | deprecated | … | superseded by ADR-0123}'
date: {YYYY-MM-DD when the decision was last updated: null}
decision-makers: {list everyone involved in the decision: null}
consulted: {list everyone whose opinions are sought (typically subject-matter experts); and with whom there is a two-way communication: null}
informed: {list everyone who is kept up-to-date on progress; and with whom there is a one-way communication: null}
---

# ADR Template

# {short title, representative of solved problem and found solution}

## Context and Problem Statement

{Describe the context and problem statement, e.g., in free form using two to three sentences or in
the form of an illustrative story. You may want to articulate the problem in form of a question and
add links to collaboration boards or issue management systems.}

<!-- This is an optional element. Feel free to remove. -->

## Decision Drivers

- {decision driver 1, e.g., a force, facing concern, …}
- {decision driver 2, e.g., a force, facing concern, …}
- … <!-- numbers of drivers can vary -->

## Considered Options

- {title of option 1}
- {title of option 2}
- {title of option 3}
- … <!-- numbers of options can vary -->

## Decision Outcome

Chosen option: "{title of option 1}", because {justification. e.g., only option, which meets k.o.
criterion decision driver | which resolves force {force} | … | comes out best (see below)}.

<!-- This is an optional element. Feel free to remove. -->

### Consequences

- Good, because {positive consequence, e.g., improvement of one or more desired qualities, …}
- Bad, because {negative consequence, e.g., compromising one or more desired qualities, …}
- … <!-- numbers of consequences can vary -->

<!-- This is an optional element. Feel free to remove. -->

### Confirmation

{Describe how the implementation of/compliance with the ADR can/will be confirmed. Is the chosen
design and its implementation in line with the decision? E.g., a design/code review or a test with a
library such as ArchUnit can help validate this. Note that although we classify this element as
optional, it is included in many ADRs.}

______________________________________________________________________

## 📐 The Twelve-Factors Architecture

### 1. Modularity

Structure the system into autonomous and well-defined modules. Each module should encapsulate a
specific responsibility with clear interfaces, enabling independent development, deployment, and
maintenance.

**🤖 AI Lens:** AI capabilities should be encapsulated as discrete, self-contained services (e.g., an
inference module, a RAG pipeline, an embedding service). Each AI component should expose a
well-defined contract (API, schema) and be independently deployable and replaceable — enabling model
swaps (e.g., switching from GPT-4 to Claude to Mistral) without impacting the broader system.
Agentic orchestration layers (e.g., LangGraph, CrewAI, Semantic Kernel) should be separated from the
models they orchestrate.

### 2. Separation of Concerns

Divide the architecture into distinct functional layers or domains, ensuring each addresses a
specific concern (e.g., UI, business logic, data access). This minimizes interdependencies and
simplifies maintenance.

**🤖 AI Lens:** Clearly separate the AI stack layers: prompt management, model inference,
retrieval/grounding (RAG), guardrails/safety, orchestration, and evaluation. Avoid coupling business
logic with prompt engineering. The AI layer should consume domain services — not replicate them.
Guardrails (content filtering, scope classifiers, PII detection) should be an independent,
cross-cutting layer, not embedded within model call logic.

### 3. Simplicity / Cost

Design the architecture to be as simple as possible, avoiding over-engineering and unnecessary
complexity. A simple architecture reduces cognitive load, accelerates onboarding, and eases future
evolutions.

**🤖 AI Lens:** Resist the temptation to "AI-ify" everything. Apply AI where it delivers measurable
value, not as a default. Prefer simpler approaches (rules, heuristics, classical ML) when they
suffice. Consider the total cost of ownership of AI components: inference costs (token consumption,
GPU/compute), fine-tuning budgets, data annotation, and ongoing evaluation. Evaluate managed AI
services vs. self-hosted models based on the cost/control trade-off.

### 4. Scalability

Ensure the architecture can handle increasing demand in terms of users, data volume, and
transactions. This includes supporting horizontal and vertical scaling, as well as data scalability
in terms of volume, velocity, and variety.

**🤖 AI Lens:** AI inference is compute-intensive and often latency-sensitive. Design for
asynchronous processing, request queuing, and batching where real-time is not required. Plan for
scaling vector databases and embedding pipelines as corpus size grows. Consider rate limits and
throughput constraints of external AI APIs. Address the scalability of agentic workflows
(multi-step, multi-model) where a single user request may trigger many downstream inference calls.

### 5. Flexibility

Allow the system to evolve easily in response to new business needs, technologies, or regulations.
This includes extensibility, configurability, and the ability to change or replace components
without major impact.

**🤖 AI Lens:** The AI landscape evolves rapidly — architectures must accommodate model upgrades,
provider switches, and paradigm shifts (e.g., from RAG to fine-tuning, from single-model to
multi-agent). Abstract model providers behind a unified interface. Externalize prompt templates,
system instructions, and tool/function definitions as configuration — not hardcoded logic. Design
for pluggable tools/skills that agents can discover and use dynamically.

### 6. Resilience & Observability

Design for robustness and transparency. The system should tolerate failures, degrade gracefully, and
recover automatically. It should also provide observability features: monitoring, alerting, logging,
and tracing to facilitate incident diagnosis and continuous improvement.

**🤖 AI Lens:** AI outputs are non-deterministic by nature — resilience means designing for
uncertainty. Implement fallback strategies: model fallback chains (primary → secondary → degraded
mode), timeout handling, and graceful degradation when AI services are unavailable. For
observability: log prompts, completions, token usage, latency, and confidence scores. Implement
LLM-specific tracing (e.g., LangSmith, Phoenix, Langfuse) to debug multi-step agent workflows.
Monitor for model drift, hallucination rates, and guardrail trigger frequency.

### 7. Performance

Optimize system responsiveness and throughput. The architecture should ensure low latency, high
processing capacity, efficient resource usage, and predictable behavior under load.

**🤖 AI Lens:** Inference latency is often the bottleneck in AI-augmented systems. Leverage caching
strategies (semantic caching, prompt-response caching), streaming responses for better perceived
performance, and model selection trade-offs (smaller/faster models for low-latency use cases vs.
larger models for quality-critical tasks). Optimize prompt length (context window management) to
reduce cost and latency. Pre-compute embeddings and indexes offline where possible.

### 8. Security & Compliance

Integrate security controls at every layer to protect data, users, and operations. Include identity
management, encryption, secure APIs, and compliance with relevant regulations (GDPR, PCI-DSS, etc.).

**🤖 AI Lens:** AI introduces novel security vectors: prompt injection (direct and indirect), data
poisoning, model exfiltration, and sensitive data leakage through model outputs. Implement input
validation and output sanitization specific to LLM interactions. Apply PII detection/masking before
sending data to external model providers. Ensure compliance with the EU AI Act risk classification
(prohibited, high-risk, limited-risk, minimal-risk). Evaluate model providers' data processing
agreements (DPA) — in particular, data residency, training data usage policies, and sub-processor
chains. For regulated sectors (banking, insurance), validate that AI usage aligns with sectoral
guidance (e.g., EBA guidelines, ACPR recommendations, DORA ICT third-party provisions).

### 9. Data Architecture & Governance

Ensure that data is a first-class citizen in the architecture. This includes:

- *Data Quality*: Guarantee accuracy, consistency, completeness, and timeliness of data.
- *Data Lineage*: Provide full traceability of data origins, transformations, and usage.
- *Data Governance*: Define clear roles, responsibilities, and policies for data management.
- *Data Availability*: Ensure that data is accessible, reliable, and well-structured.
- *Data Privacy*: Protect sensitive data and apply proper anonymization or masking where needed.

**🤖 AI Lens:** AI systems depend fundamentally on data quality — garbage in, garbage out applies
more than ever. Govern the entire AI data lifecycle: training data curation, grounding/retrieval
corpus management, embedding freshness, and feedback loop data. Implement lineage for AI-specific
artifacts: which documents were retrieved, which chunks were used in context, which model version
produced the output. Manage vector stores with the same rigor as relational databases (versioning,
access control, refresh cadence). Define clear data ownership for AI knowledge bases and ensure they
stay aligned with source-of-truth systems. Address synthetic data governance if using LLM-generated
data for training or augmentation.

### 10. Consistency

Promote a homogeneous structure and standardized practices across the architecture.

**🤖 AI Lens:** Standardize AI integration patterns across the organization: common prompt templates,
shared evaluation frameworks, unified model provider abstractions, and consistent guardrail
configurations. Avoid proliferation of ad-hoc AI integrations where each team builds its own LLM
wrapper differently. Establish an AI component catalog (approved models, embedding providers, vector
stores, orchestration frameworks) to drive consistency and reduce fragmentation.

### 11. Reusability

Promote the design of reusable components, services, APIs, and data assets. Encourage the use of
canonical models, standard interfaces, and shared libraries to reduce duplication and improve
delivery speed.

**🤖 AI Lens:** Build reusable AI building blocks: shared embedding services, common RAG pipelines,
centralized prompt libraries, and standardized evaluation harnesses. Expose AI capabilities as
internal platform services (AI-as-a-Platform) rather than embedding model calls in each application.
Reuse grounding knowledge bases across use cases where applicable. Invest in shared tooling for
prompt versioning, A/B testing, and model evaluation that all teams can leverage.

### 12. Maintainability & Evolvability

Ensure that the architecture can be easily maintained, understood, and evolved over time. This
includes documentation, clean design patterns, automated testing, low technical debt, and safe
change processes.

**🤖 AI Lens:** AI components require a distinct maintenance posture: models degrade over time
(concept drift, data drift), prompts need iterative refinement, and knowledge bases require
continuous refresh. Implement automated evaluation pipelines (evals) as the AI equivalent of
unit/integration tests — measuring accuracy, relevance, toxicity, and compliance on representative
datasets. Version-control prompts, system instructions, and tool schemas alongside application code.
Document model selection rationale, known limitations, and failure modes. Plan for the
human-in-the-loop processes needed during transitional phases and for high-stakes decisions.

______________________________________________________________________

### Twelve-Factors Scoring Matrix

Rate each option on each principle from ⭐ (1) to ⭐⭐⭐⭐⭐ (5).

| Principle | Option A | Option B | Option C | | --- | --- | --- | --- | | Modularity | | | | |
Separation of Concerns | | | | | Simplicity / Cost | | | | | Scalability | | | | | Flexibility | | |
| | Resilience & Observability | | | | | Performance | | | | | Security & Compliance | | | | | Data
Architecture & Governance | | | | | Consistency | | | | | Reusability | | | | | Maintainability &
Evolvability | | | | | **Total** | | | |

______________________________________________________________________

## 🤖 AI-Specific Decision Dimensions

<!-- Use this section when the decision involves AI components. Remove if not applicable. -->

### AI Maturity & Readiness

- **AI justification**: Is AI the right approach for this problem, or would a simpler solution
  suffice?
- **Data readiness**: Is the required data available, of sufficient quality, and properly governed?
- **Team capability**: Does the team have the skills to build, operate, and maintain AI components?

### Model Strategy

- **Model selection rationale**: {Why this model/provider? Benchmarks, cost, latency, data
  residency?}
- **Provider dependency**: {Single-provider vs. multi-provider? Lock-in risk?}
- **Deployment model**: {API-based / self-hosted / hybrid? Rationale?}

### AI Governance & Risk

- **EU AI Act risk level**: {Minimal / Limited / High / Prohibited}
- **Human-in-the-loop requirements**: {Where is human oversight mandatory?}
- **Bias & fairness considerations**: {What mitigation measures are in place?}
- **Explainability requirements**: {What level of explainability is needed for
  stakeholders/regulators?}

### AI Operations (MLOps / LLMOps)

- **Evaluation strategy**: {How will AI output quality be measured and monitored?}
- **Prompt/model versioning**: {How are prompts, configs, and model versions managed?}
- **Drift detection**: {How will model/data drift be detected and addressed?}
- **Cost monitoring**: {How will inference costs be tracked and optimized?}

______________________________________________________________________

## Deep Dive of Options Considered

### {title of option 1}

<!-- This is an optional element. Feel free to remove. -->

{example | description | pointer to more information | …}

- Good, because {argument a}
- Good, because {argument b}

<!-- use "neutral" if the given argument weights neither for good nor bad -->

- Neutral, because {argument c}
- Bad, because {argument d}
- … <!-- numbers of pros and cons can vary -->

### {title of other option}

{example | description | pointer to more information | …}

- Good, because {argument a}
- Good, because {argument b}
- Neutral, because {argument c}
- Bad, because {argument d}
- …

______________________________________________________________________

## More Information

{You might want to provide additional evidence/confidence for the decision outcome here and/or
document the team agreement on the decision and/or define when/how this decision should be realized
and if/when it should be re-visited. Links to other decisions and resources might appear here as
well.}
