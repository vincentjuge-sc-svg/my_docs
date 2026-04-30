---
title: DIT-GUXXX - Data & AI Engineering Standards
description: Data & AI Engineering Standards
author: D&IT
date: 2026-02-01
tags: [DIT, AI, Data, Engineering, Standards]
level: 1
audience: [DIT]
doc-type: internal
---
<<<<<<<< HEAD:docs/Position_Papers/Data_&_AI_Engineering_Standards-ori.md
========

**Date:** February 2026

**Department:** Digital & IT

This document is • INTERNAL

> This document is the property of Air Liquide Group. It is strictly confidential.

| Revision | Issue Date   | Prepared By                                                                                                                                                               | Changes |
|----------|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------|
| Rev 1    | Jan 29, 2026 | [Long DO CAO-SC](mailto:long.docao-sc@airliquide.com), [Solene ESTIVAL](mailto:solene.estival@airliquide.com), [Gaylord MAZELIER](mailto:gaylord.mazelier@airliquide.com) | Initial Version |
| Rev2     | Apr, 2026    |                                                                                                                                                                           |                 |
>>>>>>>> origin/main:docs/Position_Papers/Data & AI Engineering Standards-v3.md

# DIT-GUXXX - Data & AI Engineering Standards

---

- [Perimeter](#perimeter)
- [Platform capabilities](#platform-capabilities)
- [Project lifecycle](#project-lifecycle)
- [Standards](#standards)
  - [AI & Model Engineering](#ai--model-engineering)
  - [Data Engineering](#data-engineering)
  - [Development Practices](#development-practices)
  - [Infrastructure & Operations](#infrastructure--operations)
  - [Security](#security)
  - [User Experience & Documentation](#user-experience--documentation)
- [References](#references)

---

## Perimeter

With the acceleration of our digital transformation, establishing robust **Data & AI engineering standards** is essential to ensure long-term maintainability and foster reuse across the Group. To achieve this, we are defining standards (e.g. coding guidelines, development principles) for data and AI projects[^1]. These principles are mandatory for all developments on our platforms, including but not limited to projects run on the Unified Data Platform (UDP) and Generative AI (genAI) Platform.

This document can be typically used for:

- Listing technical tasks to accomplish, and thus estimating cost of development
- Checking a project has fulfilled all the technical requirements in [preparation of a Technical and Architecture Design Authority (TADA)](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_VFSNKA11UjWHFGO1vn/VersionId_HEAD)
- Sharing our best practices as part of the onboarding of a new team member
- Converging our technical stack to our platforms standards

## Platform capabilities

According to principle [DIT-GP03-2](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UzDHJuk2fe3x3Dwf4u/VersionId_HEAD), we attach to each standard the relevant platform capability enabled to ensure modularity and reusability. A capability is a building block of the technical solution. They are categorized as follow:

<img height="500" src="./imgs/media/image1.png" alt="overview"/>

*Figure 2: capabilities of the Data & AI Platform*

- **Environment:** capabilities identical to what can be found in classic software engineering.
- **Data Platform:** capabilities related to data engineering ensuring data are captured, refined, and served reliably.
- **Predictive Machine Learning (ML):** capabilities strongly relying on the data platform stack especially for accessing the data. We decouple experimentation from product creation (e.g. AI Labs/ML XP vs CI/CD), which provide reusable modules to ensure the best level of security and to reduce the time to market.
- **genAI:** capabilities split between workplace empowered tools (e.g. self-service agents such as Gemini chatbot or notebookLM) and self-managed genAI products (e.g. Buying or ALign chatbots).
- **Cross capabilities:** capabilities required by both classical ML and genAI applications. Best practices encountered in software and data such as Software Development LifeCycle (SDLC) and Continuous Integration Continuous Deployment (CI/CD) are extended to traditional and generative AI applications. Note that fast-moving and innovating partners are allowed to be integrated in our technical foundations.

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

### Development Practices

#### Code Versioning
*Capabilities: code/package repository, CI/CD*

**`AI-GUI-11A`** — Experiment

- **Centralized version control:** All source code, including prompts and configuration files (excluding secrets!), must be version-controlled within [[Air Liquide's managed GitLab instance]{.underline}](https://git.apps.airliquide.com/dashboard/groups). Code must never be stored in personal/nominative repositories, but instead utilize a Subgroup > Project hierarchy.

**`AI-GUI-11B`** — MVP

- **Git Workflow:** Teams must follow a simplified workflow where `main` represents production-deployed code and `develop` serves as the integration branch for ongoing MVP features. All new developments must occur in short-lived branches, following [[conventional commits]{.underline}](https://www.conventionalcommits.org/en/v1.0.0/#summary).

**`AI-GUI-11C`** — Scale

- **Main Branch Protection:** The `main` branch must be strictly protected; direct commits are prohibited. Merges to `main` and `develop` are only permitted through Merge Requests (MRs) that pass all automated CI/CD checks.
- **Peer Review:** Every MR requires at least one approval from a designated peer.
- **Release:** Every production release must be marked with a Git Tag following Semantic Versioning. Every tag must include a "Release Note".

---

#### Interactive Development Environment (IDE)
*Capabilities: code/package repository*

**`AI-GUI-12A`** — Experiment

- **AI-Assisted Engineering:** You must use GitHub Copilot as a VS Code extension. You may install extensions on your IDE provided they come from a verified, trustworthy publisher such as Microsoft, GitHub, GitLab, AWS or Docker (more [[Recommendations on extensions]{.underline}](https://docs.google.com/presentation/d/1UM_74qMQHc1VyU1porZySRojQYzY6hKUgdx397cSEuw/edit?slide=id.g376dd89be6a_0_18#slide=id.g376dd89be6a_0_18)).
- **Notebooks and modules:** While interactive environments (e.g., [[Jupyter on Data Studio]{.underline}](https://sites.google.com/airliquide.com/gdo-datastudio/home)) are permitted, we encourage the usage of modular Python packages (.py files) to ease automated unit testing and CI/CD integration. [[Anaconda is forbidden]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR&rnd=1770798058417#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UeTFFIU9H9qgo0rtL4/DocumentId_UuE4pOk7RJM8O9GOwo/VersionId_HEAD) and [[Google Colab is limited]{.underline}](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UeTFFIU9H9qgo0rtL4/DocumentId_UuE6DME9GMaqVNb0YX/VersionId_HEAD) to learning purposes only.

**`AI-GUI-12B`** — MVP

- Code must be written in formal Python modules.

---

#### Virtual Environment & Dependencies
*Capabilities: code/package repository, CI/CD*

**`AI-GUI-13A`** — Experiment

- **Project Isolation:** Every project must use a dedicated virtual environment to prevent library conflicts (e.g. uv). While a standard `requirements.txt` is acceptable for simplicity, the use of lockfiles (e.g., `uv.lock`) is preferred to guarantee that the environment remains fully reproducible.
- **Immutability:** All dependencies must be "hard-pinned" (e.g., `pandas==2.2.1`) to prevent "bias or inadequacy" caused by unexpected library updates during automated deployments.
- **Explicit Python Runtime:** The specific Python version (e.g., 3.11.x) must be explicitly defined in the configuration files (e.g., `.python-version` or `pyproject.toml`).

**`AI-GUI-13B`** — MVP

- **Lifecycle Separation:** Projects using `pyproject.toml` should separate dependencies between production and development to limit deployed resources and minimize the production attack surface.
- **Micro-Environment Architecture:** Each service within a project (e.g., data processing vs. API exposition) must maintain its own independent environment to avoid library conflicts.
- **Containerization:** Applications must be containerized (e.g. Docker) providing a consistent execution environment across all infrastructures. All images must be stored and tagged in Air Liquide's managed container registries.
- **Packages source:** All packages must be sourced from Air Liquide's [[authorized internal repository]{.underline}](https://nexus.apps.airliquide.com/#browse/welcome).

**`AI-GUI-13C`** — Scale

- **Dockerfile Optimization:** Container images must be minimized using multi-stage builds and lightweight base images (e.g., `python:3.11-slim`).
- **Vulnerability Scanning:** Container images must undergo automated scanning within the GitLab CI/CD pipeline.

---

#### Code Quality
*Capabilities: code/package repository*

**`AI-GUI-14A`** — Experiment

- **Standardized Scaffolding:** Projects should start from the relevant code template to facilitate knowledge sharing across the organization:
  - [[Classical ML]{.underline}](https://gdo.pages.apps.airliquide.com/ml-area/mlops-documentation-user-guide/docs/ml_initiative_template_doc/getting_started/)
  - genAI
- **Syntactic Consistency:** Python codebases should adhere to PEP 8 style guidelines to ensure readability and reduce technical debt.

**`AI-GUI-14B`** — MVP

- **Functional Decoupling:** Modules must strictly separate data ingestion, processing, exposition (e.g. API), and user interface (UI) logic.
- **Google Style Convention:** Docstrings must follow the Google Style format.
- **Commit Pre-hooks:** Pre-commit hooks must be configured to run linters and syntax checks locally.

**`AI-GUI-14C`** — Scale

- **Type Hinting:** Python type hints are mandatory for all function signatures.

---

### Infrastructure & Operations

#### Cloud Provider
*Capabilities: data platform, Environment*

**`AI-GUI-15A`** — Experiment

- **Classical ML:** Use AWS for high-scale, structured data workloads requiring mature MLOps pipelines and robust compute instances.
- **Generative AI:** Prioritize GCP for LLM development and integration, leveraging Vertex AI services.
- **Sovereign Data — China:** Alibaba Cloud is mandatory for any project utilizing data originating from or hosted in Mainland China.

**`AI-GUI-15B`** — MVP

- **Managed Services Preference:** Prioritize "Managed" (PaaS/SaaS) over "Self-hosted" (IaaS) solutions to reduce operational overhead, and ensure security patches are handled by the provider.
- **Cross-Cloud Consistency:** Regardless of the provider, all projects must implement a standard tagging schema for cost tracking and resource ownership.

**`AI-GUI-15C`** — Scale

- **Elasticity & Serverless Strategy:** Implement autoscaling and serverless architectures where possible to ensure high availability and limit resource consumption.
- **Resilience & Disaster Recovery:** Architecture must support multi-zone or multi-region deployments based on the application\'s criticality to ensure reliability and resilience.
- **High Availability (HA):** Mission-critical systems must maintain high availability through automated failover mechanisms to ensure continuous service and safety.

---

#### FinOps
*Capabilities: Environment*

**`AI-GUI-16A`** — Experiment

- **Sandbox Allocation:** Every experimental AI project must be provisioned within a standalone sandbox environment with processing quotas to prevent resource contention and "runaway" costs.
- **Scalability Forecasting:** For every POC, an initial estimation of infrastructure, data storage, and processing costs must be documented for both current development and the projected production phase.

**`AI-GUI-16B`** — MVP

- **Infrastructure & Storage Tracking:** Teams should monitor the cumulative cost of compute instances, specialized hardware (GPUs/TPUs), and high-frequency data storage.
- **Token & API Usage:** For Generative AI projects, real-time monitoring of token consumption (input/output) and third-party API call volumes is mandatory to prevent budget overruns.

**`AI-GUI-16C`** — Scale

- **Continuous monitoring:** Financial performance is monitored continuously through real-time dashboards and standardized metadata tagging for granular cost attribution. Any deviation from the projected cost must be immediately flagged by automated budget alerts.

---

#### Logging
*Capabilities: Environment*

**`AI-GUI-17A`** — Experiment

- **Baseline Debugging:** Implement basic logging to capture application flow and system state, facilitating rapid troubleshooting.

**`AI-GUI-17B`** — MVP

- **Standardized Severity Levels:** Logs must utilize standard levels (e.g., DEBUG, INFO, WARNING, ERROR, CRITICAL) to ensure clear communication of system health.
- **Log Persistence:** All system logs (including "reasoning" steps for genAI projects) must be persisted in durable storage to ensure historical data is available for "post-mortem" incident analysis and long-term accountability.

**`AI-GUI-17C`** — Scale

- **Centralized Telemetry:** Logging must be centralized using enterprise tools (e.g., Datadog or Cloud Logging) via OpenTelemetry (OTEL) for vendor-agnostic, standardized monitoring.

---

#### Monitoring
*Capabilities: Environment*

**`AI-GUI-18C`** — Scale

- **Performance Metrics:** Actively follow execution metrics to detect anomalies, latencies, monitor resource efficiency, and ensure systems meet safety and performance benchmarks.
- **Memory Integrity & Volatility:** Systems must monitor RAM and VRAM occupancy to prevent "Out of Memory" (OOM) failures that lead to service downtime.
- **Model performance:** see AI-GUI-08C.
- **Token & API usage:** see AI-GUI-17B.

---

#### Environments
*Capabilities: A/B testing, CI/CD*

**`AI-GUI-19B`** — MVP

- **Functional Decoupling:** Development (Dev) and Production (Prod) environments must be separated at the network and permission levels. Infrastructure configurations must be synchronized (see IaC section).

**`AI-GUI-19C`** — Scale

- **Standardized Tiering (Dev, Pre-prod, Prod):** Projects must implement a three-tier architecture.
- **Deployment strategy:** You must deploy according to a strategy (e.g. blue/green, canary, rolling or A/B) based on the use case\'s criticality and the required level of human supervision.
- **Automated CI/CD Pipelines:** All code and model deployments must be handled by automated pipelines to ensure reproducibility, auditability, and to minimize human error in critical systems.

---

#### Infrastructure as Code (IaC)
*Capabilities: Environment*

**`AI-GUI-20A`** — Experiment

- **Comprehensive Cataloging:** You must document the full list of utilized services, infrastructure components, options, and parameters.

**`AI-GUI-20B`** — MVP

- **IaC Tooling:** Infrastructure must be provisioned using [[openTofu]{.underline}](https://tech-guides.apps.airliquide.com/docs/cs/gcp-lzi/tooling/algcp-tf-provider/).
- **Architectural Decision Records (ADR):** In the event of significant architecture decisions, teams must record them in an **ADR**, and share them in TADA and CTO team.

---

### Security

#### Secrets Management
*Capabilities: Environment*

**`AI-GUI-21A`** — Experiment

- **Mandatory Externalization:** Secrets (API keys, database credentials, certificates) must never be committed, and must be shared through an end-to-end encrypted channel.

**`AI-GUI-21B`** — MVP

- **External secrets manager:** Projects must use an external secrets manager (e.g. GCP Secret Manager or HashiCorp Vault).

**`AI-GUI-21C`** — Scale

- **Scheduled Rotation:** All production secrets must have an enforced rotation policy.
- **Automated Secret Detection:** Every GitLab project must have Secret Detection enabled in the CI/CD pipeline to "monitor and alert in the event of deviations" (e.g., accidental commits of hardcoded keys).
- **Incident Revocation:** In the event of a system breach or incident reporting, secrets must be immediately revocable via the central vault.

---

#### Access Control
*Capabilities: Environment*

**`AI-GUI-22A`** — Experiment

- **Centralized Authentication:** All access to environments, data repositories, and model endpoints must be managed through a centralized Identity and Access Management (IAM) provider using Single Sign-On (SSO) protocols.
- **Identity Separation:** A strict logical separation must exist between "User Identities" (for developers/researchers) and "Service Identities" (for automated pipelines and agents).

**`AI-GUI-22B`** — MVP

- **Token-Based Authorization:** Programmatic access to APIs must utilize secure, short-lived tokens rather than static long-lived keys.
- **Least Permission Principle:** Access to data and compute resources must be restricted to the minimum permissions required for a specific task.
- **Role-Based Access Control (RBAC):** Access to data must be granted via RBAC, ensuring that users have permissions commensurate with their specific project role (e.g., Data Analyst vs. Data Engineer). The user access should be revised on a regular basis.
- **Lifecycle Environment Isolation:** Access tokens and permissions must be environment-specific.

**`AI-GUI-22C`** — Scale

- **Secretless Authentication:** Implementation of Workload Identity Federation (WIF) or managed identities is required for cloud-to-cloud or service-to-service communication to eliminate the need for hardcoded credentials in codebases or environment variables.
- **Just-In-Time (JIT) Access:** Elevated administrative privileges should be granted on-demand and for a limited duration, rather than assigned permanently, to mitigate the risk of credential theft.
- **Infrastructure as Code (IaC) Provisioning:** All access rights and role assignments must be defined and granted via declarative code.

---

#### Encryption — Data at Rest
*Capabilities: Environment*

**`AI-GUI-23A`** — Experiment

- **Mandatory Algorithm:** All persistent storage must use at least AES-256.
- **Full-Disk Encryption (FDE):** All physical assets and developer workstations must have OS-level encryption (e.g., FileVault on macOS) enabled.
- **Cloud-Native Controls:**
  - For "public" or "internal" data: Service-Managed Keys (SMK) is permitted to facilitate rapid development.
  - For "confidential internal" and "confidential external" data: Customer-Managed Keys (CMK) is mandatory.
  - Any use of "confidential secret" data is prohibited.

**`AI-GUI-23B`** — MVP

- **Cloud-Native Controls:** Hardware Security Module (HSM) Keys is mandatory for "confidential secret" data.

---

#### Encryption — Data in Transit
*Capabilities: Environment*

**`AI-GUI-24A`** — Experiment

- **HTTPS Everywhere:** All HTTP traffic must be redirected to **HTTPS.**

**`AI-GUI-24B`** — MVP

- **Private Link / Endpoints:** To prevent AI data from traversing the public internet, use cloud-native private connectivity for communication between your Virtual Private Cloud (VPC) and managed AI services.
- **VPC Peering Isolation:** All services must operate within isolated subnets with strictly defined network security groups that whitelist only necessary traffic flows.

**`AI-GUI-24C`** — Scale

- **Certificate Management:** Use a centralized, automated certificate authority (CA) for issuing and rotating short-lived certificates.

---

#### Encryption — Data in Use
*Capabilities: Environment*

*(Standards to be defined — no requirements at any phase yet.)*

---

#### Adversarial Defense
*Capabilities: guardrails*

**`AI-GUI-26B`** — MVP

- **Input Validation & Sanitization:** Protect against "Prompt Injection" or malicious data inputs designed to bypass safety filters.

**`AI-GUI-26C`** — Scale

- **Adversarial Testing:** Test models against edge cases or intentional attempts to "break" the model.
- **Validation at Boundaries:** see AI-GUI-05C.

---

### User Experience & Documentation

#### General Design System
*Capabilities: exposition*

**`AI-GUI-27B`** — MVP

- **Standardized Design Language:** UI components must utilize the [Group's approved design system](https://sites.google.com/airliquide.com/design-system/) to ensure a familiar, accessible, and inclusive experience.

---

#### Data Insights & Visualization
*Capabilities: exposition, data platform*

**`AI-GUI-28A`** — Experiment

- **Demonstration tool:** Rapid-prototyping frameworks (e.g., Streamlit) are permitted exclusively for POC and internal demonstrations to facilitate immediate stakeholder feedback and feasibility validation. The underlying business logic and data processing layers must be decoupled from the presentation layer to ensure a seamless migration to the Group-approved production stack.

**`AI-GUI-28B`** — MVP

- **DataViz Standard:** Use the Group-approved business intelligence tool (PowerBI) for descriptive and diagnostic insights.
- **Application Standard:** Use authorized Web App frameworks (React for custom builds or the Group's target Low-Code/No-Code platform) for interactive AI tools and prescriptive workflows.

**`AI-GUI-28C`** — Scale

- **Interpretability Layer:** Visualizations must clearly distinguish between genuine data and AI-generated inferences.
- **Explainability:** AI systems should be as explainable as possible, with interfaces that allow users to understand outputs, sources, and limitations. Black box model risks should be assessed and mitigated.

---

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

#### Project Documentation

**`AI-GUI-30A`** — Experiment

- **Standardized Repository Entry:** Every project must include a `README.md` detailing clear installation steps, environment requirements, and basic usage procedures.
- **Architecture Diagram:** Detailed architectural diagrams, including data flows and integration points.
- **Scientific Benchmarking:** Documentation must include a "Benchmark against the State of the Art," comparing internal assets and external research to justify the selected approach.
- **Experimentation Ledger:** A formal record of models explored, high-level architecture, data sources used, and testing methodologies.
- **Transition Analysis:** The POC must conclude with a results summary and technical recommendations for the Minimum Viable Product (MVP) phase.

**`AI-GUI-30B`** — MVP

- **Security & Performance Validation:** User Acceptance Testing (UAT) reports and performance benchmarks. Documentation should include penetration testing (if relevant).
- **Model & MLOps Governance:** "MLOps Manual" must detail the training pipeline, data quality dimensions (unicity, accuracy), and deployment triggers.
- **Service Level Objectives (SLO):** Defined in collaboration with business stakeholders.

**`AI-GUI-30C`** — Scale

- **Service Level Agreements (SLA):** Technical SLOs must be formalized into SLAs to ensure accountability and monitor effective human oversight.
- **Operating Manuals:** Details of routine maintenance, knowledge base issues, and a technical FAQ to support a "healthy working experience" for support teams.
- **Incident & Recovery Procedures:** Rapid-handling guide for incidents, utilizing relevant reporting and analysis tools to mitigate operational risks.

---

## References

- GIO tech guides: [[https://tech-guides.apps.airliquide.com/]{.underline}](https://tech-guides.apps.airliquide.com/)
- Bluebook principles: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/Uj7jXGI99c7JlD6e4z/view/Uj7jZyc2WY4l8ff6bo?filters=%5B%5D&searchInAttachments=true)
- Bluebook CDIO: [[https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard]{.underline}](https://aodocs.altirnao.com/1/domain/airliquide.com/library/UdqAx8N08JrrUIg6dO/dashboard)

[^1]: Hereafter, when we refer to an AI project, we mean either classical ML or genAI project

[^2]: Except for edge cases we know are dependant on the hardware state even when the random seed is provided (e.g. training on GPU)

[^3]: Not to be confused with data engineering orchestration framework such as Airflow