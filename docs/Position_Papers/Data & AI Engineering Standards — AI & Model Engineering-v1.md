---
title: DIT-GUXXX - Data & AI Engineering Standards — AI & Model Engineering
description: AI & Model Engineering Standards for ML and Generative AI projects
author: D&IT
date: 2026-02-01
tags: [DIT, AI, ML, GenAI, Engineering, Standards]
level: 1
audience: [DIT]
doc-type: internal
---

**Date:** February 2026

**Department:** Digital & IT

This document is • INTERNAL

> This document is the property of Air Liquide Group. It is strictly confidential.

| Revision | Issue Date   | Prepared By                                                                                                                                                               | Changes |
|----------|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------|
| Rev 1    | Jan 29, 2026 | [Long DO CAO-SC](mailto:long.docao-sc@airliquide.com), [Solene ESTIVAL](mailto:solene.estival@airliquide.com), [Gaylord MAZELIER](mailto:gaylord.mazelier@airliquide.com) | Initial Version |
| Rev2     | Apr, 2026    |                                                                                                                                                                           |                 |

# DIT-GUXXX - Data & AI Engineering Standards — AI & Model Engineering

---

- [Perimeter](#perimeter)
- [Platform capabilities](#platform-capabilities)
- [Project lifecycle](#project-lifecycle)
- [Standards](#standards)
  - [AI & Model Engineering](#ai--model-engineering)
  - [Data Engineering](#data-engineering)
  - [User Experience & Documentation](#user-experience--documentation)
- [References](#references)

---

## Perimeter

With the acceleration of our digital transformation, establishing robust **AI & Model Engineering standards** is essential to ensure long-term maintainability and foster reuse across the Group. This document covers standards specific to Machine Learning (ML) and Generative AI (genAI) projects[^1]: model engineering, data pipelines, and AI-specific user experience requirements. These principles are mandatory for all AI developments on our platforms, including but not limited to projects run on the Unified Data Platform (UDP) and Generative AI (genAI) Platform.

This document can be typically used for:

- Listing technical tasks to accomplish, and thus estimating cost of development
- Checking a project has fulfilled all the AI-specific technical requirements in [preparation of a Technical and Architecture Design Authority (TADA)](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_VFSNKA11UjWHFGO1vn/VersionId_HEAD)
- Sharing our best practices as part of the onboarding of a new AI team member
- Converging our technical stack to our platforms standards

> For general software development best practices (code versioning, infrastructure, security, UX), refer to the companion document: **Data & AI Engineering Standards — Development Best Practices**.

## Platform capabilities

According to principle [DIT-GP03-2](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UzDHJuk2fe3x3Dwf4u/VersionId_HEAD), we attach to each standard the relevant platform capability enabled to ensure modularity and reusability. A capability is a building block of the technical solution. They are categorized as follow:

<img height="500" src="./imgs/media/image1.png" alt="overview"/>

*Figure 2: capabilities of the Data & AI Platform*

- **Predictive Machine Learning (ML):** capabilities strongly relying on the data platform stack especially for accessing the data. We decouple experimentation from product creation (e.g. AI Labs/ML XP vs CI/CD), which provide reusable modules to ensure the best level of security and to reduce the time to market.
- **genAI:** capabilities split between workplace empowered tools (e.g. self-service agents such as Gemini chatbot or notebookLM) and self-managed genAI products (e.g. Buying or ALign chatbots).
- **Cross capabilities:** capabilities required by both classical ML and genAI applications. Best practices encountered in software and data such as Software Development LifeCycle (SDLC) and Continuous Integration Continuous Deployment (CI/CD) are extended to traditional and generative AI applications.

<img height="600" src="./imgs/media/image2.png" alt="overview"/>

## Project lifecycle

We will distinguish standards depending on the development phase. As a reminder, we describe below the 3 phases an AI project goes through with Go/NoGo gate:

<img src="./imgs/media/image3.png" alt="overview" height="400">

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

![](./schemas/ai_app_patterns_map_1.drawio.png)

Air Liquide data practitioners who need to work with Air Liquide data must do so using Group-approved tooling. Whenever such tooling exists, we mention it explicitly.

---

### AI & Model Engineering

#### Programming Language
*Capabilities: code/package repository*

**`AI-GUI-01A`** — Experiment

- **Python and SQL:** Python is the mandatory language for all new AI and Machine Learning projects.
  - All new developments must use the latest major version of Python.
  - The use of R or Julia is discouraged for new projects to avoid fragmentation of skills and support.
- SQL remains an authorized processing language for data preparation and retrieval tasks.

**`AI-GUI-01C`** — Scale

- **Upgrade to latest version:** Teams must commit to migrating to the latest stable minor version regularly to leverage critical security patches and performance optimizations.

---

#### Model Versioning
*Capabilities: model versioning, model repository*

**`AI-GUI-02A`** — Experiment

- **Reproducibility:** Any results must be exactly reproducible[^2]. This translates in versioning models to the highest degree such as hyperparameters (e.g., maximum depth of random forest tree, learning rate, etc.), or exact model version (e.g. claude-4.5-sonnet@20251030), temperature.
- For ease of reuse, we recommend saving intermediate steps such as checkpoints and weights of trained models.

**`AI-GUI-02B`** — MVP

- **Semantic versioning:** Production models used for inference must follow semantic versioning and be stored in an artifact registry (e.g. Sonatype Nexus Repository, AWS Artifact Repository, or GCP Artifact Registry).

**`AI-GUI-02C`** — Scale

- **Automated versioning:** Versioning must be managed via an automated CI/CD pipeline to ensure full reproducibility and the ability to revert to previous versions at any time.
- Avoid using "auto-update" or "latest" model aliases in production — relying on these can lead to silent, unpredicted changes in behavior.
- All parameters and hyperparameters used during model generation must be included in the metadata.

---

#### Orchestration Framework[^3]
*Capabilities: agent management, guardrails, training inference pipeline, orchestration*

**`AI-GUI-03A`** — Experiment

- **Standard framework:** You should rely on one of the most popular existing orchestration frameworks for which you can easily find support either in the community or via AI assistants (e.g., scikit-learn, ADK).

**`AI-GUI-03B`** — MVP

- **Basic guardrails:** Guardrails are set up to prevent misuse of the application.

**`AI-GUI-03C`** — Scale

- **Compatibility with observability:** Framework must be compatible with:
  - Experiment tracking tool
  - Observability tool
  - Guardrails
  - Human in the loop

---

#### Model Origin
*Capabilities: LLM model garden, genAI XP, responsible AI*

**`AI-GUI-04A`** — Experiment

- **Google first:** You should first assess Google models (gemini, gemma) from Vertex AI as a baseline. Alternative models (e.g., Anthropic, Qwen) may only be considered if a performance benchmark demonstrates a significant advantage in accuracy, latency, or cost that cannot be met by the baseline models. Any model must be accessed through Vertex AI Model Garden. Models that are known for generating content out of our code of conduct must be avoided.
- **Compliance with confidentiality level:** When manipulating confidential secret data, only the Google models are authorized.

---

#### Prompt Engineering
*Capabilities: LLM, model versioning*

**`AI-GUI-05A`** — Experiment

- **System vs user prompt:** System and user prompts must be separated and logged. Adhere to model provider best practices for optimal performance. System prompts must comply with [[BlueBook writing guidelines]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UjDXFhWwFM8xXfp5Hm/VersionId_HEAD) and the [[group code of conduct]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UmiblU11y3m4PYetpF/VersionId_HEAD).

**`AI-GUI-05B`** — MVP

- **Versioned system prompt:** System prompts should be considered as a model parameter. Any change must be logged and versioned.

**`AI-GUI-05C`** — Scale

- **Prompt Optimization:** Prompts must be optimized to reduce costs by limiting the number of input/output tokens. For multi-turn interactions, you should compress and/or limit the conversation history whenever possible.
- **Validation at Boundaries:** Data entering or leaving the model must be validated against a schema at runtime. If a model returns an extra field not in the schema, the system must trigger a `ValidationError` rather than attempting to process it.

---

#### Training & Finetuning
*Capabilities: training inference pipeline, data versioning, model monitoring*

**`AI-GUI-06A`** — Experiment

- **Version-Controlled Lineage:** Each training and configuration step must be recorded and reproducible, analogous to model versioning. All datasets, hyperparameters, and environmental seeds (e.g., train-test splits) must be version-controlled.
- **Bias and Limitation Disclosure:** Any hypotheses and/or limitations regarding the training set, such as potential biases or missing data, must be explicitly identified and documented.
- **Experiment Tracking:** Every training or fine-tuning run must be logged using an experiment tracking framework to record hyperparameters, code versions, and results.
- **Capacity & Resource:** Project teams must provide technical specifications for production environments, including estimates for data volumetry, training duration, and resource consumption (execution time, RAM, and storage). Hardware requirements must be justified based on these estimates. The same applies to the inference phase.

**`AI-GUI-06B`** — MVP

- **Workflow Recoverability:** Training workflows must be tracked, with regular checkpoints implemented for long-running processes to ensure recoverability.
- **Feature store:** Recurrent features must be documented with clear ownership and lineage, and added to the core data model by the data domain manager if required.

**`AI-GUI-06C`** — Scale

- **Drift & Accuracy Monitoring:** Systems must implement continuous evaluation loops to detect "Model Drift" or "Data Drift" post-deployment. Accuracy metrics must be tracked against a baseline to trigger retraining or human intervention when performance decays.
- **Validation Relevance Review:** Testing and training sets must undergo periodic reviews to ensure they remain representative of current user behavior and evolving data profiles.
- **Efficiency Mandate:** Teams must evaluate and implement optimization techniques such as quantization, pruning, or model distillation.

---

#### Agents
*Capabilities: agent management*

**`AI-GUI-07A`** — Experiment

- **Contextual Scoping:** Agents must be provided with the minimum data context required for the immediate task to mitigate "lost-in-the-middle" reasoning errors and prevent unauthorized data exposure.
- **Tool-set Restraint:** Available tools must be explicitly whitelisted and restricted to the functional minimum required for the use case.
- **Capability Transparency:** Systems must explicitly document and log when an agent possesses "Write" permissions or the ability to execute environment-altering commands (e.g., CLI, API mutations).

**`AI-GUI-07B`** — MVP

- **Deterministic Circuit Breakers:** Mission-critical operations (e.g., data deletion, significant financial transactions) must bypass agentic "judgment" and trigger a hardcoded human-in-the-loop (HITL) authorization requirement.
- **Interoperability Standards:** Agent-to-tool communication should utilize standardized, schema-driven interfaces (e.g., Model Context Protocol, OpenAPI, or A2A) to ensure modularity and ease of audit.

**`AI-GUI-07C`** — Scale

- **Resource Budgeting:** Every agentic session must have enforced `max_iterations`, `max_token_usage`, and/or `max_cost` thresholds to prevent recursive loops and "token-burn."
- **Failure Integrity:** In the event of a tool or API failure, agents must be engineered to report the specific error.
- **Escalation Thresholds:** If an agent\'s reasoning confidence falls below a set limit, the system must pause and escalate to a human supervisor.

---

#### Evaluation
*Capabilities: model monitoring*

**`AI-GUI-08A`** — Experiment

- **Exploratory Data Analysis (EDA):** A comprehensive analysis of the data must be conducted and documented to evaluate content, identify potential bias, and assess critical quality dimensions.
- **Testing:** Functional validation must be performed to ensure the model\'s logic remains reliable and resilient before moving to User Acceptance Testing (UAT).
- **Performance metric:** Performance indicators must be co-defined by the technical team and User Researchers. Priority must be given to "Direct Metrics" that isolate the model's specific performance (e.g., Precision, Recall) as opposed to "Proximate Business Metrics" (e.g., total sales or plant throughput) which are susceptible to external environmental noise and confounding variables.

**`AI-GUI-08B`** — MVP

- **Collecting feedback:** Basic feedback mechanisms must be designed to allow users to report incidents and data quality issues, enabling rapid handling and adjustment of the system based on real-world context changes.

**`AI-GUI-08C`** — Scale

- See **Validation Relevance Review** and **Drift & Accuracy Monitoring** in AI-GUI-06C.

---

### Data Engineering

#### Data Sources
*Capabilities: data platform*

**`AI-GUI-09A`** — Experiment

- **Centralized Storage:** All datasets must be stored in secure, backed-up, and shared environments (e.g., Cloud Buckets or Group-approved shared drives) to ensure availability and prevent data loss.
- **Source Lineage:** The origin of all data sources must be clearly documented and traceable to ensure the integrity of the training set.
- **Compliance:** Preliminary checks must be performed by the data owner (accountable for security) to ensure data sources respect intellectual property rights, GDPR, and [[confidentiality levels]{.underline}](https://docs.google.com/document/d/1Ex6WDC3Sc4AsExlFOzqW1au5asMYhNVgGJtiuKwXIi4/edit?tab=t.0) for sensitive information.

**`AI-GUI-09B`** — MVP

- **Automated Integration:** Data sources must be integrated into automated and orchestrated pipelines to ensure reliability and resilience.
- **Standardized Nomenclature:** Processed data must follow defined Group nomenclature and [[Unified Data Platform (UDP)]{.underline}](https://docs.google.com/presentation/d/1s3ohmWhWV0emAO_3zQOm7004oDvlNyzrLBPr2NJqv4A/edit?slide=id.g2b4a7758726_0_2091#slide=id.g2b4a7758726_0_2091) architecture.
- **Quality Dimensions:** Automated unit tests must validate critical data quality dimensions (e.g. unicity, completeness) before data enters the model.

**`AI-GUI-09C`** — Scale

- **Proactive Surveillance:** Data quality must be continuously monitored in production to identify potential issues or inadequacy that could lead to model bias.
- **Automated Alerting:** Real-time alerts must be configured to trigger upon detection of data anomalies, enabling rapid handling of incidents.
- **Single Source of Truth (SSOT):** You must follow [[Group standards]{.underline}](https://sites.google.com/airliquide.com/udp/understand/the-al-data-platform) to prevent data duplication and ensure the SSOT is identified, maintaining data integrity across the organization.
- **Data Lifecycle Optimization:** Implement automated lifecycle policies that transition aging data to "Cold" storage classes or trigger permanent deletion based on retention policies. Define specific TTL (Time-to-Live) settings to reduce redundant storage costs (e.g. in non-production environments).

---

#### Processing
*Capabilities: data platform*

**`AI-GUI-10A`** — Experiment

- **Standardized Tooling:** Processing engines must utilize Group-validated tools (e.g., dbt, Airbyte, pyspark) to ensure compatibility with existing infrastructure and security protocols.
- **Separation of Concerns:** Application configuration and sensitive secrets must be stored separately from the source code (e.g., using environment variables or vault services) to protect system integrity.

**`AI-GUI-10B`** — MVP

- **Automated Orchestration:** Processing tasks must be managed by an orchestration layer (e.g., Airflow) to handle dependencies, retries, and failure logging automatically.
- **Incident Reporting Integration:** Orchestration must be linked to logging tools to ensure that any processing failures are reported and analyzed immediately.
- **Resource Budgeting:** Processing jobs should be monitored to avoid excessive compute costs.

**`AI-GUI-10C`** — Scale

- **Performance Engineering:** If relevant, data should be partitioned (e.g., Hive-style `dt=YYYY-MM-DD/`), sharded, or indexed to guarantee fast retrieval and low-latency outputs. Pipelines should prioritize delta/incremental loads over full refreshes. High-frequency access patterns must utilize caching mechanisms to reduce redundant computation.
- **Historical Traceability:** Data formats must support the history of modifications — utilizing event-driven architectures, snapshots, Delta formats, or Slowly Changing Dimensions (SCD) — to ensure auditability and recoverability.
- **Automated Alerting:** Real-time alerts must be configured to trigger upon detection of abnormal computational costs.

---

### User Experience & Documentation

#### Chatbot Interfaces
*Capabilities: exposition*

**`AI-GUI-29A`** — Experiment

- **Mandatory Self-Identification:** Interfaces must explicitly disclose their non-human nature at the initiation of every session. Systems must avoid simulating human emotions or "sentience" that could lead to over-reliance or misplaced trust by the employee.
- **Contextual Citation & Source Grounding:** Content-based generated output must provide granular, inline citations to the original source material. Cited documents should be accessible to the user based on their existing access rights, or provide a clear path to request access.

**`AI-GUI-29B`** — MVP

- **Asynchronous Communication (SSE):** During long-running inference tasks, responses should be delivered via Server-Sent Events (SSE) or equivalent streaming protocols. This provides immediate visual feedback and prevents the perception of system failure.
- **Cognitive "Thinking Trace":** For complex reasoning, the interface should provide an expandable "thinking trace" (Chain-of-Thought). This allows users to understand the logic, sources, and limitations of the output before it is finalized.

**`AI-GUI-29C`** — Scale

- **High-Sensitivity Alerts:** If a response is derived from "confidential secret" level data, the interface must display a prominent warning to inform the user of their specific responsibilities regarding the handling and further distribution of that output.

---

## References

- GIO tech guides: [[https://tech-guides.apps.airliquide.com/]{.underline}](https://tech-guides.apps.airliquide.com/)
- Bluebook principles: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%5D&searchInAttachments=true)
- Bluebook CDIO: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard)

[^1]: Hereafter, when we refer to an AI project, we mean either classical ML or genAI project

[^2]: Except for edge cases we know are dependant on the hardware state even when the random seed is provided (e.g. training on GPU)

[^3]: Not to be confused with data engineering orchestration framework such as Airflow
