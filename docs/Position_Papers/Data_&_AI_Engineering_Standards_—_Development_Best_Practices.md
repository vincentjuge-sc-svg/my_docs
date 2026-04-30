---
title: DIT-GUXXX - Data & AI Engineering Standards — Development Best Practices
description: Development Best Practices Standards for Data & AI projects
author: D&IT
<<<<<<<< HEAD:docs/Position_Papers/Data_&_AI_Engineering_Standards_—_Development_Best_Practices.md
date: 2026-04
========
date: 2026-02-01
>>>>>>>> origin/main:docs/Position_Papers/Data & AI Engineering Standards — Development Best Practices-v1.md
tags: [DIT, Engineering, Development, Infrastructure, Security, Standards]
level: 1
audience: [DIT]
doc-type: internal
---
<<<<<<<< HEAD:docs/Position_Papers/Data_&_AI_Engineering_Standards_—_Development_Best_Practices.md

========

**Date:** February 2026

**Department:** Digital & IT

This document is • INTERNAL

> This document is the property of Air Liquide Group. It is strictly confidential.

| Revision | Issue Date   | Prepared By                                                                                                                                                               | Changes |
|----------|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------|
| Rev 1    | Jan 29, 2026 | [Long DO CAO-SC](mailto:long.docao-sc@airliquide.com), [Solene ESTIVAL](mailto:solene.estival@airliquide.com), [Gaylord MAZELIER](mailto:gaylord.mazelier@airliquide.com) | Initial Version |
| Rev2     | Apr, 2026    |                                                                                                                                                                           |                 |

>>>>>>>> origin/main:docs/Position_Papers/Data & AI Engineering Standards — Development Best Practices-v1.md
# DIT-GUXXX - Data & AI Engineering Standards — Development Best Practices

---

<<<<<<<< HEAD:docs/Position_Papers/Data_&_AI_Engineering_Standards_—_Development_Best_Practices.md
## Perimeter

========
- [Perimeter](#perimeter)
- [Platform capabilities](#platform-capabilities)
- [Project lifecycle](#project-lifecycle)
- [Standards](#standards)
  - [Development Practices](#development-practices)
  - [Infrastructure & Operations](#infrastructure--operations)
  - [Security](#security)
  - [User Experience & Documentation](#user-experience--documentation)
- [References](#references)

---

## Perimeter

>>>>>>>> origin/main:docs/Position_Papers/Data & AI Engineering Standards — Development Best Practices-v1.md
With the acceleration of our digital transformation, establishing robust **development best practices** is essential to ensure long-term maintainability and foster reuse across the Group. This document covers standards applicable to all data and AI projects[^1] regarding software engineering, infrastructure, security, and user experience. These principles are mandatory for all developments on our platforms, including but not limited to projects run on the Unified Data Platform (UDP) and Generative AI (genAI) Platform.

This document can be typically used for:

- Listing technical tasks to accomplish, and thus estimating cost of development
- Checking a project has fulfilled all the development and operational technical requirements in [preparation of a Technical and Architecture Design Authority (TADA)](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_UdqAx8N08JrrUIg6dO/ViewId_UdqAyjs4l1DPrYWBIA/DocumentId_VFSNKA11UjWHFGO1vn/VersionId_HEAD)
- Sharing our best practices as part of the onboarding of a new team member
- Converging our technical stack to our platforms standards

<<<<<<<< HEAD:docs/Position_Papers/Data_&_AI_Engineering_Standards_—_Development_Best_Practices.md
> For AI and model engineering specific requirements (model versioning, prompt engineering, agents, data pipelines), refer to the companion document: [**Data & AI Engineering Standards — AI & Model Engineering**](./Data_&_AI_Engineering_Standards_—_AI_&_Model_Engineering.md)
========
> For AI and model engineering specific requirements (model versioning, prompt engineering, agents, data pipelines), refer to the companion document: **Data & AI Engineering Standards — AI & Model Engineering**.
>>>>>>>> origin/main:docs/Position_Papers/Data & AI Engineering Standards — Development Best Practices-v1.md

## Platform capabilities

According to principle [DIT-GP03-2](https://aodocs.altirnao.com/?aodocs-domain=airliquide.com&locale=fr_FR#Menu_viewDoc/LibraryId_Uj7jXGI99c7JlD6e4z/ViewId_Uj7jZyc2WY4l8ff6bo/DocumentId_UzDHJuk2fe3x3Dwf4u/VersionId_HEAD), we attach to each standard the relevant platform capability enabled to ensure modularity and reusability. A capability is a building block of the technical solution. They are categorized as follow:

<img height="500" src="./imgs/media/image1.png" alt="overview"/>

*Figure 2: capabilities of the Data & AI Platform*

- **Environment:** capabilities identical to what can be found in classic software engineering.
- **Data Platform:** capabilities related to data engineering ensuring data are captured, refined, and served reliably.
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

Standards are organized into themes > topics (e.g. Development Practices > Code Versioning). We provide them for each topic at each phase. They must be understood as minimal requirements. For ease of reference, we associate to each principle = (topic × phase) a unique identifier **AI-GUI-NN{A,B,C}**, the last letter indicating whether the principle applies to the **A:** experiment, **B:** MVP or **C:** scale phase. The subsequent phase inherits and overrides (whenever applicable) the specifications of the previous stage. To each topic we attach the enabled capability listed in Section [Platform Capabilities](#platform-capabilities).

Air Liquide data practitioners who need to work with Air Liquide data must do so using Group-approved tooling. Whenever such tooling exists, we mention it explicitly.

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
- **Model performance:** see AI-GUI-08C (AI & Model Engineering Standards).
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
- **Validation at Boundaries:** see AI-GUI-05C (AI & Model Engineering Standards).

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
