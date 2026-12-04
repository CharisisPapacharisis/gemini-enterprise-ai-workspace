
# Enterprise Skills

## Overview

Gemini Enterprise Skills provide reusable task methodologies
that extend the capabilities of the employee-facing assistant.

Skills encapsulate instructions, contextual references,
executable scripts, and output templates using the open
Agent Skills standard.

They enable organizations to standardize recurring business
activities without developing dedicated agents or custom
applications for every use case.

## Skill Catalog

| Skill | Department | Implementation Pattern |
|---|---|---|
| Commercial Proposal Reviewer | Sales | Standalone SKILL.md |
| Supplier Risk Assessment | Procurement | Instructions, Python, references |
| Executive Briefing Generator | Management | Instructions, references, assets |

The catalog demonstrates three implementation patterns:

1. Reusable task instructions combined with enterprise grounding.
2. Hybrid LLM reasoning and deterministic code execution.
3. Modular contextual guidance and reusable output templates.

## Repository Structure

```text
skills/
├── README.md
├── commercial-proposal-planner/
│   └── SKILL.md
├── supplier-risk-assessment/
│   ├── SKILL.md
│   ├── scripts/
│   │   └── calculate_risk.py
│   └── references/
│       └── calculation-contract.md
└── executive-briefing-generator/
    ├── SKILL.md
    ├── references/
    │   └── reporting-guidelines.md
    └── assets/
        └── executive-briefing-template.md
```

## Skill Package Architecture

A skill package can contain the following components:

| Component | Required | Responsibility |
|---|---|---|
| SKILL.md | Yes | Metadata and core execution instructions |
| scripts/ | No | Executable Python or Bash logic |
| references/ | No | Supplementary context and methodology |
| assets/ | No | Templates and reusable output resources |

The SKILL.md file is the required entry point.

YAML frontmatter defines the skill identifier,
description, and optional metadata.

The Markdown body defines the task methodology,
required inputs, execution instructions, output
requirements, and operating boundaries.

### Example Metadata

```yaml
---
name: commercial-proposal-reviewer
description: >
  Reviews customer proposals, pricing calculations,
  discounts, and commercial approval requirements.
metadata:
  author: Nordic Retail Group
  version: "1.0"
  department: Sales
---
```

The description supports skill discovery and helps
the assistant determine when the skill is relevant.

## Progressive Disclosure

The Agent Skills standard supports a modular
context-loading design based on progressive disclosure.

### Level 1: Metadata

The skill name and description support discovery
and relevance matching.

### Level 2: Instructions

The SKILL.md body provides the task methodology
when the skill is selected.

### Level 3: Supporting Resources

References, scripts, and assets provide additional
context or executable functionality when required.

This design improves modularity and maintainability
and can reduce unnecessary context consumption.

The exact internal context-loading implementation
is managed by the platform.

## Logical Architecture

```mermaid
flowchart TD
    U[Employee Request] --> S[Skill Selection]
    M[Skill Metadata] --> S
    S --> I[Skill Instructions]
    I --> A[Gemini Enterprise Assistant]

    R[Optional References] --> A
    T[Optional Scripts] <--> A
    D[Connected Enterprise Knowledge] <--> A
    F[Output Assets] --> A

    A --> O[Standardized Business Output]
```

This diagram represents logical architectural
relationships rather than the internal Google
Cloud service implementation.

## Separation of Responsibilities

| Component | Responsibility |
|---|---|
| Skill | Reusable task methodology |
| Data store | Authoritative enterprise knowledge |
| Assistant | Task execution and contextual reasoning |
| Script | Deterministic calculations and validation |
| Reference | Supplementary methodological context |
| Asset | Reusable output template |
| Agent | Specialized conversational experience |
| Workflow | Multi-step process orchestration |
| Tool | Executable capability or system integration |

Skills define how a task should be performed,
while connected enterprise sources provide the
business information required to perform it.

This separation reduces duplication of business
policies across multiple skill definitions.

---

## Commercial Proposal Reviewer

### Business Objective

Standardize commercial proposal assessments
across the sales organization.

The skill supports pricing calculations,
commercial policy interpretation, approval
identification, and proposal recommendations.

### Implementation Pattern

Standalone SKILL.md combined with connected
enterprise knowledge.

```mermaid
flowchart LR
    U[Customer Proposal] --> A[Gemini Enterprise]
    S[Commercial Review Skill] --> A
    D[Product and Commercial Policies] --> A
    A --> O[Structured Proposal Assessment]
```

### Enterprise Knowledge Dependencies

- SALES-001: Product Portfolio.
- SALES-002: Pricing and Discount Policy.
- SALES-004: Proposal Guidelines.
- Relevant customer profiles.
- SEC-001: AI Acceptable Use Policy.

### Capabilities

- Product and list-price identification.
- Discounted proposal calculations.
- Commercial policy compliance assessment.
- Approval requirement identification.
- Gross margin assessment when costs are available.
- Standardized proposal review output.

### Example Invocation

Review a customer proposal for Arctic Stores
containing 1,000 SmartHub Pro units and 500
AirPure X2 units, both with a 25% discount.

Payment terms are Net 60 and proposal validity
is 45 days.

### Architectural Decision

Commercial thresholds, product prices, and
approval rules are retrieved from authoritative
enterprise documents rather than hardcoded into
the skill.

This allows business policies to evolve
independently of the skill methodology.

### Source Definition

[Commercial Proposal Reviewer](commercial-proposal-planner/SKILL.md)

The populated source uses the `commercial-proposal-planner` directory name. Upload its `SKILL.md` as a standalone file.

---

## Supplier Risk Assessment

### Business Objective

Provide a standardized supplier risk assessment
combining enterprise knowledge retrieval,
deterministic calculations, and contextual
business recommendations.

### Implementation Pattern

Hybrid LLM reasoning and deterministic
Python execution.

```mermaid
flowchart TD
    U[Supplier Assessment Request] --> A[Gemini Enterprise]
    S[Supplier Risk Skill] --> A
    D[Enterprise Data Store] <--> A

    A -->|Structured JSON Inputs| P[Python Calculation Script]
    P -->|Validated JSON Result| A

    A --> O[Supplier Risk Assessment]
```

### Enterprise Knowledge Dependencies

- PROC-001: Supplier Onboarding Policy.
- PROC-002: Supplier Risk Framework.
- PROC-003: NorthSupply Contract.
- PROC-004: Baltic Logistics Contract.
- PROC-005: Supplier Evaluation Report.
- FIN-001: Expense Approval Matrix.
- SEC-001: AI Acceptable Use Policy.

### Responsibility Separation

The language model is responsible for:

- Retrieving supplier assessment metrics.
- Retrieving applicable risk policies.
- Constructing structured calculation inputs.
- Interpreting calculation results.
- Identifying contractual and approval requirements.
- Producing contextual recommendations.

The Python script is responsible for:

- Input validation.
- Weighted numerical calculations.
- Risk classification.
- Structured JSON output.

### Deterministic Calculation

The weighted supplier score is calculated as:

Weighted Score = Sum of (Dimension Score × Dimension Weight / 100)

The script uses Python's Decimal module for
numerical calculations.

Business weights and risk classification
thresholds are provided as structured inputs
rather than hardcoded into the calculation logic.

This keeps the enterprise policy authoritative
while making the calculation mechanism reusable.

### Example Script Input

```json
{
  "scores": {
    "financial": 80,
    "delivery": 56,
    "quality": 75,
    "compliance": 90,
    "information_security": 90
  },
  "weights": {
    "financial": 25,
    "delivery": 25,
    "quality": 20,
    "compliance": 15,
    "information_security": 15
  },
  "bands": {
    "low": 90,
    "moderate": 80,
    "high": 60,
    "critical": 0
  }
}
```

### Example Calculation

| Dimension | Score | Weight | Contribution |
|---|---:|---:|---:|
| Financial | 80 | 25% | 20 |
| Delivery | 56 | 25% | 14 |
| Quality | 75 | 20% | 15 |
| Compliance | 90 | 15% | 13.5 |
| Information Security | 90 | 15% | 13.5 |
| Total | | 100% | 76 |

The resulting supplier risk classification is High.

### Execution Characteristics

The script uses the Python standard library.

It does not require:

- External Python dependencies.
- Google Cloud credentials.
- External API calls.
- A separately deployed backend.
- Direct access to enterprise data sources.

The assistant provides the required inputs,
and the script returns the calculation result.

Deterministic execution improves reproducibility
for identical validated inputs.

However, input correctness still depends on
accurate retrieval and interpretation of
enterprise information.

The actual invocation of the packaged script
depends on the platform's execution capabilities.

### Example Invocation

Assess NorthSupply's supplier risk and recommend
whether we should proceed with its contract
renewal.

Recalculate the supplier score using the supplied
Python script and report the calculation
execution status.

### Source Definitions

- [Skill Definition](supplier-risk-assessment/SKILL.md)
- [Python Calculation Script](supplier-risk-assessment/scripts/calculate_risk.py)
- [Calculation Contract](supplier-risk-assessment/references/calculation-contract.md)

---

## Executive Briefing Generator

### Business Objective

Standardize management-facing business briefings
using organizational reporting principles and
reusable output templates.

### Implementation Pattern

Modular instructions, references, and assets.

```mermaid
flowchart TD
    U[Management Request] --> A[Gemini Enterprise]
    S[Core Skill Instructions] --> A
    R[Reporting Guidelines] --> A
    T[Executive Briefing Template] --> A
    D[Enterprise Knowledge] <--> A
    A --> O[Structured Executive Briefing]
```

### Package Responsibilities

| File | Responsibility |
|---|---|
| SKILL.md | Task methodology and execution instructions |
| reporting-guidelines.md | Organizational reporting standards |
| executive-briefing-template.md | Standardized output structure |

### Output Structure

The briefing template provides the following
management-oriented sections:

- Executive summary.
- Business context and evidence.
- Options and trade-offs.
- Financial and governance implications.
- Recommendation.
- Next steps.
- Sources and assumptions.

### Example Invocation

Prepare an executive briefing for the upcoming
leadership meeting covering supplier renewal
priorities, major customer opportunities, and
relevant commercial risks for 2027.

### Architectural Decision

Separate organizational reporting guidelines
and output templates from the main skill
instructions.

This allows reporting standards to evolve
independently of the task methodology and
improves maintainability.

Supporting resources should contain reusable
methodology rather than duplicated enterprise
business data.

### Source Definitions

- [Skill Definition](executive-briefing-generator/SKILL.md)
- [Reporting Guidelines](executive-briefing-generator/references/reporting-guidelines.md)
- [Executive Briefing Template](executive-briefing-generator/assets/executive-briefing-template.md)

---

## Deployment, invocation, and version management

Upload a standalone `SKILL.md` for instruction-only skills. For skills with scripts, references, or assets, use the [PowerShell packaging commands](../CLI-REFERENCE.md#skill-packages) and upload one ZIP per skill in Gemini Enterprise. The proof of concept uses manual uploads.

See the [skill execution guide](../architecture/skill-execution.md) for invocation and selection, Git versus application version history, rollback, and the proposed approval and distribution flow.

## Governance

Skill creation and organizational distribution
are separate administrative considerations.

The intended application configuration is:

| Setting | Value |
|---|---|
| Enable Skills | Enabled |
| Enable Skill Sharing | Enabled |
| Sharing Without Admin Approval | Disabled |

The employee-facing application supports skill
creation, execution, editing, and version history.

The administrative console supports organizational
skill management and sharing governance.

Organizations should establish appropriate
controls for:

- Skill ownership and maintenance.
- Review of natural-language instructions.
- Review of executable scripts and dependencies.
- Version management.
- Distribution permissions.
- Sensitive information handling.
- Applicable data residency requirements.
- Access to connected enterprise information.

Executable skill packages require review of
both their instructions and their executable code.

Administrative approval does not independently
establish downstream data authorization.

## Employee Skills vs Agent Platform Skill Registry

Employee-facing Gemini Enterprise Skills and
the developer-oriented Skill Registry in Gemini
Enterprise Agent Platform represent distinct
management and consumption environments.

| Dimension | Employee Skills | Agent Platform Skill Registry |
|---|---|---|
| Primary audience | Employees and business users | Developers and platform teams |
| Management | Gemini Enterprise UI | Developer APIs and platform tooling |
| Consumption | Employee-facing assistant | Compatible developer-built agents |
| Deployment | Markdown or ZIP upload | Registry-managed packages |
| Project scope | Implemented | Not deployed |

Both follow the modular skill concept, but
they should not be treated as interchangeable
platform capabilities.

## Skills vs Agents vs Workflows

| Requirement | Recommended Capability |
|---|---|
| Reuse an organizational methodology | Skill |
| Standardize recurring output formats | Skill |
| Combine instructions with calculations | Skill with executable scripts |
| Provide a dedicated departmental assistant | Chat Agent |
| Automate a multi-step business process | Workflow Builder |
| Implement proprietary orchestration or integrations | ADK and Agent Runtime |

Skills extend the general assistant with
reusable task-specific capabilities.

Agents provide specialized conversational
experiences with their own configuration.

Workflows provide structured orchestration
of multiple business activities.

As of December 2026, employee-facing Gemini
Enterprise Skills should not be assumed to
be directly invocable by custom agents.

Reusable methodologies can nevertheless be
adapted into agent instructions when required.

## Architectural Decisions

### AD-S01: Skills as reusable configuration artifacts

Maintain skill definitions in the repository
rather than exclusively within the application UI.

This supports reproducibility, review,
version control, and controlled deployment.

### AD-S02: Separate methodology from business knowledge

Avoid hardcoding business policies, product
prices, and approval thresholds within skill
instructions.

Retrieve authoritative information from
connected enterprise sources where possible.

This reduces duplicated business logic and
inconsistency when policies change.

### AD-S03: Deterministic execution where appropriate

Use executable scripts for calculations and
operations requiring deterministic logic.

Use the language model for information
retrieval, interpretation, and contextual
business reasoning.

Validate structured inputs before calculation.

### AD-S04: Modular references and assets

Maintain supporting methodology and output
templates separately from core instructions.

This improves maintainability and allows
individual resources to evolve independently.

### AD-S05: Advisory rather than authorization

Skills provide business assistance and
recommendations.

Natural-language instructions do not replace
enterprise authorization, access controls,
or formal approval workflows.

### AD-S06: Governed organizational distribution

Separate individual skill development from
organizational distribution.

Require appropriate administrative review
before distributing business-critical or
executable skills to other employees.

## References

- [Gemini Enterprise Skills](https://docs.cloud.google.com/gemini/enterprise/docs/skills)
- [Manage Skills](https://docs.cloud.google.com/gemini/enterprise/docs/manage-skills)
- [Agent Skills Standard](https://agentskills.io/)
- [Agent Skills Specification](https://agentskills.io/specification)
- [Gemini Enterprise Documentation](https://docs.cloud.google.com/gemini/enterprise/docs)
