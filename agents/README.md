
# Gemini Enterprise Agents

## Overview

The Nordic Retail Group solution implements native
chat agents using the Gemini Enterprise Workflow Builder.

The agents extend a shared enterprise knowledge
foundation with departmental instructions, model
configuration, attached knowledge, and specialized
subagent orchestration.

## Agent Catalog

| Agent | Implementation Pattern | Business Domain |
|---|---|---|
| HR Advisor | Single-agent enterprise retrieval | Human Resources |
| Sales Intelligence | Retrieval and attached knowledge | Sales |
| Procurement Analyst | Multi-agent orchestration | Procurement |

## Implementations

- [HR Advisor](#nrg-hr-advisor)
- [Sales Intelligence](#nrg-sales-intelligence)
- [Procurement Analyst](#nrg-procurement-analyst)
- [Google-Managed Agents](google-managed-agents.md)

## Registered agent comparison

| Dimension | BigQuery Data Agent | Commercial Calculator |
|---|---|---|
| Development | Managed BigQuery Conversational Analytics | Custom Python with the Agent Development Kit (ADK) |
| Hosting | Google-managed analytics service | Agent Runtime |
| Gemini Enterprise registration | Direct A2A | Native ADK registration |
| Integration identifier | A2A Agent Card | Reasoning Engine resource name |
| Primary capability | Live SQL analytics over selected BigQuery sources | Deterministic profitability and approval calculations through a Python tool |
| Custom Python | No | Yes |
| Agent Gateway required for the selected registration path | No | No |

For the final showcase, use the [BigQuery Data Agent](../integrations/README.md#direct-a2a-integration) to answer an analytical question against live data. Then use the Commercial Calculator to evaluate a proposal against the documented business rules. Its Python tool produces the same calculation given the same inputs, while the conversational agent collects inputs and explains the result.

## Architecture

```mermaid
flowchart TD
    U[Enterprise Users] --> GE[Gemini Enterprise]
    GE --> H[HR Advisor]
    GE --> S[Sales Intelligence]
    GE --> P[Procurement Analyst]

    K[Attached Briefing Template] --> S

    P --> C[Contract Specialist]
    P --> R[Supplier Risk Specialist]

    H <--> D[Enterprise Data Store]
    S <--> D
    P <--> D
    C <--> D
    R <--> D

    GCS[Cloud Storage] -->|Document Ingestion| D
```

## Native Agent Development

Agents are configured through the visual designer
in the employee-facing Gemini Enterprise application.

Configuration includes:

- Agent identity and description.
- Operating instructions.
- Model selection.
- Connected data sources and tools.
- Directly attached knowledge.
- Suggested prompts.
- Subagent configuration.
- Execution schedules where supported.

## Knowledge Integration Patterns

### Managed retrieval

Connected data stores provide retrieval over
centralized enterprise information.

This is appropriate for larger document collections
and independently managed business knowledge.

### Directly attached knowledge

Small reference documents can be attached directly
to an agent's Knowledge configuration.

These documents are loaded into the model context
rather than retrieved from the shared search index.

This is appropriate for agent-specific templates
and reusable methodological references.

### Hybrid knowledge configuration

The Sales Intelligence Agent combines centralized
enterprise retrieval with a directly attached
account briefing template.

This separates authoritative business facts from
agent-specific presentation requirements.

## Multi-Agent Architecture

Native chat agents can contain multiple independently
configured agent nodes.

The Procurement Analyst uses a root agent with
specialized contractual and supplier risk subagents.

This pattern separates responsibilities while
retaining managed agent execution.

Each node can have its own model, instructions,
data sources, and supporting context.

Model-driven delegation should be distinguished
from explicit workflow execution and deterministic
process control.

## Chat Agents vs Workflow Chat Agents

| Pattern | Architecture |
|---|---|
| Single-step chat agent | One configured agent node |
| Multi-step chat agent | Root agent with native subagents |
| Workflow chat agent | Conversational agent orchestrating published workflows or remote ADK agents |

A workflow chat agent extends the conversational
experience with separately deployed capabilities.

## Model Selection Strategy

Use Flash models for targeted retrieval and routine
employee assistance.

Use Pro models for more complex reasoning, synthesis,
and coordination tasks.

Multi-agent architectures allow model selection
at the individual node level.

Additional agent nodes may introduce latency
and model consumption, so decomposition should
be justified by the business requirements.

## Agent Lifecycle

```mermaid
flowchart LR
    D[Draft] --> C[Created Agent]
    C --> S[Sharing Request]
    S --> A[Admin Approval]
    A --> U[Authorized Users]
```

Agent development, creation, and organizational
distribution are distinct lifecycle stages.

The intended governance configuration requires
administrative approval before organizational
agent sharing.

Agent definitions are maintained in the repository
as manually reproducible configuration artifacts.

## Scheduling

Native chat agents can execute predefined prompts
on recurring schedules.

Scheduled chat agent executions appear in Chats.

Multi-step workflows provide a separate scheduling
mechanism through workflow triggers and run history.

Scheduling should be configured according to
business requirements and consumption quotas.

No recurring schedules are activated in the
current implementation.

## Governance and Authorization

Enterprise agent architecture should distinguish:

- Application access.
- Agent discovery and invocation permissions.
- Enterprise data authorization.
- Downstream tool and action authorization.

Departmental specialization does not constitute
a document-level access control boundary.

Agent instructions provide behavioral guidance
rather than independently enforced security controls.

## Architectural Decisions

### AD-A01: Native agent development

Use the managed visual designer where platform
capabilities satisfy the business requirements.

Avoid custom agent runtime infrastructure for
standard departmental assistance.

### AD-A02: Shared enterprise knowledge

Reuse centralized enterprise data stores across
departmental agents.

Avoid unnecessary duplication of business documents.

### AD-A03: Workload-based model selection

Choose models according to the complexity and
responsibilities of each agent node.

### AD-A04: Hybrid knowledge configuration

Use directly attached references for small
agent-specific templates and centralized retrieval
for authoritative business information.

### AD-A05: Selective multi-agent decomposition

Introduce specialist subagents when responsibility
separation provides meaningful maintainability
or orchestration benefits.

Do not use multi-agent architectures merely
to increase the number of agents.

### AD-A06: Controlled distribution

Separate agent development from organization-wide
distribution and apply administrative review.

## References

- [Chat Agent Overview](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/chat-agents)
- [Create a Chat Agent](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-chat-agent)
- [Workflow Chat Agents](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-workflow-chat-agent)
- [Agent Scheduling](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/schedule-chat-agent)
- [Agent Sharing](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/share-chat-agent)

## NRG HR Advisor

### Purpose

A departmental chat agent providing employee
assistance based on authoritative HR documentation.

### Configuration

| Parameter | Value |
|---|---|
| Agent type | Native chat agent |
| Development method | Workflow Builder designer |
| Model family | Gemini Flash |
| Data source | NRG General Enterprise Knowledge |
| Source integration | Cloud Storage managed data store |
| Attached knowledge | None |
| Public web grounding | Disabled where configurable |
| Subagents | None |
| External actions | None |

### Instructions

See [Agent Instructions](hr-advisor/instructions.md).

### Knowledge Dependencies

- Employee handbooks.
- Annual leave policy.
- Travel and expenses policy.
- Remote working policy.
- Employee onboarding guide.
- Financial approval matrix.

### Suggested Prompts

- Compare annual leave policies in Sweden and Germany.
- What approvals are required for international travel?
- Create an onboarding checklist for a Swedish employee.

### Architecture

```mermaid
flowchart LR
    U[Employee] --> A[HR Advisor]
    A <--> D[Enterprise Data Store]
    A --> R[Grounded HR Guidance]
```

### Design Decisions

#### Retrieval-based knowledge

Use the connected enterprise data store rather
than attaching copies of corporate policies.

This preserves centralized knowledge management
and avoids loading the entire policy collection
into the model context for every interaction.

#### Flash model

Use a Flash model for routine information retrieval
and employee assistance, prioritizing responsiveness
and efficient model consumption.

#### Advisory operation

The agent provides policy guidance without
authorizing expenses, leave or employment decisions.

Its departmental instructions guide behavior but
do not establish a document authorization boundary.

## NRG Sales Intelligence

### Purpose

A specialized sales chat agent supporting customer
account intelligence, commercial proposal analysis,
opportunity assessment and meeting preparation.

### Configuration

| Parameter | Value |
|---|---|
| Agent type | Native chat agent |
| Development method | Workflow Builder designer |
| Model family | Gemini Pro |
| Data source | NRG General Enterprise Knowledge |
| Attached knowledge | Account briefing template |
| Public web grounding | Disabled initially |
| Subagents | None |
| External actions | None |

### Instructions and Resources

- [Agent Instructions](sales-intelligence/instructions.md)
- [Account Briefing Template](sales-intelligence/knowledge/account-briefing-template.md)

### Architecture

```mermaid
flowchart TD
    U[Sales Representative] --> A[Sales Intelligence Agent]
    A <--> D[Enterprise Data Store]
    K[Attached Briefing Template] --> A
    A --> O[Account Intelligence or Proposal Review]
```

### Knowledge Integration Pattern

The agent combines two knowledge mechanisms:

#### Connected data store

Provides retrieval over authoritative customer
profiles, product prices, commercial policies
and corporate strategy documents.

#### Attached knowledge

Provides a small agent-specific reporting template
loaded directly into the agent context.

The template contains methodology and output
requirements rather than enterprise business facts.

### Model Selection

Use a Pro model for complex commercial assessments,
multi-document reasoning and customer intelligence.

Model selection is aligned with workload complexity
rather than standardized across every agent.

### Methodology Reuse

Commercial proposal assessment instructions are
adapted from the Commercial Proposal Reviewer skill.

The agent does not directly invoke the installed
employee-facing skill.

This illustrates reuse of business methodology
across distinct Gemini Enterprise capabilities.

### Governance

The agent operates in an advisory capacity.

Commercial approvals, customer record modifications
and contractual commitments remain outside its
configured capabilities.

Departmental specialization does not independently
enforce document-level authorization.

## NRG Procurement Analyst

### Purpose

A native multi-agent procurement assistant supporting
supplier risk assessments, contractual analysis,
renewal recommendations, and approval identification.

The implementation separates procurement responsibilities
across a coordinating root agent and specialized
subagents using the Gemini Enterprise visual designer.

### Configuration

| Agent Node | Model Family | Responsibility |
|---|---|---|
| Procurement Analyst | Gemini Pro | Coordination and synthesis |
| Contract Specialist | Gemini Flash | Contractual and financial analysis |
| Supplier Risk Specialist | Gemini Pro | Risk assessment and remediation |

All three nodes use the existing NRG General Enterprise
Knowledge data store.

No external actions, custom runtime, or separately
deployed agent backend are required.

### Architecture

```mermaid
flowchart TD
    U[Procurement Employee] --> A[Procurement Analyst]
    A <--> C[Contract Specialist]
    A <--> R[Supplier Risk Specialist]

    A <--> D[Enterprise Data Store]
    C <--> D
    R <--> D

    A --> O[Consolidated Procurement Recommendation]
```

The diagram represents logical delegation and
information dependencies rather than a guaranteed
execution sequence.

### Agent Definitions

- [Root Agent](procurement-analyst/instructions.md)
- [Contract Specialist](procurement-analyst/subagents/contract-specialist.md)
- [Supplier Risk Specialist](procurement-analyst/subagents/supplier-risk-specialist.md)

The Markdown definitions preserve the configured
instructions for manual deployment and source review.

They are not a native agent import format.

### Responsibility Separation

#### Root Agent

Interprets the user's objective, coordinates
specialist analysis, consolidates findings, and
produces a unified procurement recommendation.

#### Contract Specialist

Analyzes supplier contracts, contractual deadlines,
financial obligations, renewal provisions, and
applicable approval requirements.

#### Supplier Risk Specialist

Retrieves assessment metrics, applies the weighted
supplier risk methodology, and identifies remediation
and monitoring requirements.

### Knowledge Architecture

All agent nodes retrieve information from the
shared enterprise data store.

Relevant knowledge includes:

- Supplier Onboarding Policy.
- Supplier Risk Framework.
- Supplier contracts.
- Supplier Evaluation Report.
- Expense Approval Matrix.
- AI Acceptable Use Policy.

Business information remains centralized rather
than being duplicated across agent instructions.

Agent-specific instructions define responsibilities
and retrieval priorities.

They do not restrict access to individual documents
within the shared data store.

### Model Selection

Flash is used for targeted contractual information
retrieval and policy lookup.

Pro is used for complex risk assessment, coordination,
and multi-document synthesis.

Model selection is aligned with workload complexity.

### Methodology Reuse

The supplier assessment methodology is adapted
from the Supplier Risk Assessment skill.

The native chat agent does not directly invoke
the installed skill or its Python calculation script.

Risk calculations in this implementation are
performed through model reasoning.

Deterministic calculation requirements can be
addressed through separately implemented tools
or code-based agents.

### Example Invocation

Prepare a comprehensive renewal assessment for
NorthSupply, combining contract analysis, supplier
risk, remediation requirements, and approvals.

### Architectural Decisions

#### Multi-agent responsibility separation

Use specialized subagents instead of embedding
all procurement responsibilities within one
large instruction set.

This creates clearer responsibility boundaries
and supports independent node configuration.

#### Shared enterprise retrieval

Reuse the existing managed enterprise knowledge
base rather than creating duplicate data stores.

#### Workload-based model selection

Configure models independently for extraction,
analysis, and coordination responsibilities.

#### Advisory operation

The agent produces procurement recommendations
without authorizing supplier renewals, executing
payments, or modifying supplier records.

Formal business approvals remain outside the
agent's configured capabilities.


## Custom Code-Based Agent

The NRG Commercial Calculator demonstrates
code-based Gemini Enterprise extensibility
using ADK and Agent Runtime.

The agent delegates financial calculations
and commercial approval evaluation to a
deterministic Python tool.

The implementation demonstrates:

- ADK function calling.
- Deterministic business logic.
- Terraform-managed deployment prerequisites.
- Managed Agent Runtime deployment.
- Native Gemini Enterprise ADK registration.

See [Commercial Calculator](commercial-calculator/README.md).