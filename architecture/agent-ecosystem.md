
# Gemini Enterprise Agent Ecosystem

## Overview

Gemini Enterprise provides a centralized employee
experience for consuming enterprise knowledge,
Google-managed agents, custom agents, and workflows.

The platform supports multiple agent development
and delivery patterns, ranging from prebuilt
capabilities to externally developed agents.

## Logical Architecture

```mermaid
flowchart TD
    U[Enterprise Users] --> GE[Gemini Enterprise]
    GE --> AG[Agent Gallery]

    AG --> GM[Google-Managed Agents]
    AG --> WB[Workflow Builder]
    AG --> MP[Marketplace Agents]
    AG --> AR[Registered ADK Agents]

    WB --> CA[Chat Agents]
    WB --> WA[Workflow Agents]

    ADK[Agent Development Kit] --> RT[Agent Runtime]
    RT -->|Agent Registration| AR

    CA --> DS[Enterprise Data Stores]
    WA --> CT[Connector Tools and Actions]
    RT --> CT
    RT --> API[Custom APIs and MCP Tools]
```

This diagram represents logical platform
relationships rather than the physical
Google Cloud service topology.

## Platform Components

| Component | Responsibility |
|---|---|
| Gemini Enterprise | Employee-facing AI experience |
| Agent Gallery | Agent discovery and distribution |
| Workflow Builder | No-code and low-code development |
| Agent Platform | Developer-oriented agent platform |
| ADK | Code-based agent development framework |
| Agent Runtime | Managed agent execution |
| Marketplace | Third-party agent distribution |
| MCP | Tool and context integration |
| A2A | Inter-agent communication |

## Native Agent Development

Workflow Builder supports the creation of chat
agents and multi-step workflows within the
Gemini Enterprise application.

### Chat Agents

Chat agents provide specialized conversational
experiences through configurable:

- Instructions.
- Model selection.
- Enterprise knowledge sources.
- Tools and integrations.
- Suggested prompts.
- Agent orchestration where supported.

Typical use cases include HR assistants,
sales intelligence, and procurement support.

#### Chat agent development options

Both creation methods use Workflow Builder.

| Method | How it works |
|---|---|
| Natural-language creation | Describe the agent's purpose and behavior, and Workflow Builder generates an initial configuration. You can refine it visually in designer mode. |
| Designer mode | Configure agent nodes, instructions, models, data sources, and supported subagents directly in the visual flow builder. |

Nordic Retail Group uses designer mode to make agent settings and source selection explicit. For the Procurement Analyst, connect the required data store to the application first, then select it in the agent's designer configuration. Google documents that conversational prompts cannot enable or connect data stores in the Cloud sources category, including Cloud Storage and BigQuery. [Google Cloud chat agent creation guide](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-chat-agent)

#### Chat agent configuration

| Configuration | Responsibility |
|---|---|
| Name and description | Identify the agent and explain when employees should use it. |
| Instructions | Define behavior, business methodology, and expected outputs. |
| Model | Select the Gemini model that handles the agent's requests. |
| Data and tools | Select connected enterprise sources and executable capabilities available to the agent. |
| Knowledge | Attach reference files directly to the agent. |
| Personalization | Offer starter prompts that show employees how to use the agent. |
| Subagents | Delegate specialized tasks to configured subagents where supported. |
| Schedule | Configure recurring execution when the use case calls for it. |

[Google Cloud chat agent configuration guide](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-chat-agent#create_a_chat_agent_using_the_flow_builder)

#### Connected data stores and attached Knowledge

Google documents that directly uploaded Knowledge files and chat attachments enter the model context on every turn, subject to a combined 800,000-token limit. Google recommends connected data stores for large reference libraries. [Google Cloud guidance on document libraries](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-chat-agent#best_practices_for_creating_agents)

| Dimension | Connected data store | Attached Knowledge |
|---|---|---|
| Retrieval mechanism | Managed search selects relevant content. | Uploaded files enter the model context directly. |
| Large document collections | Preferred for policy manuals, contract libraries, and other large collections. | Best suited to a small set of task-specific files. |
| Source updates | Refresh ingestion or let the connector synchronize, depending on configuration. | Replace or update the files attached to the agent. |
| Context consumption | Retrieved content uses context for the current request. | Attached content uses context on each turn. |
| Typical NRG use | Shared policies, product records, and supplier contracts. | An agent-specific assessment rubric or output template. |

#### Model selection strategy

These are starting recommendations for the NRG proof of concept. Compare answer quality, citations, and response time on representative cases before settling on a model.

| Agent | Recommended model family | Reason |
|---|---|---|
| HR Advisor | Flash | Routine policy lookups and employee questions benefit from low latency. |
| Sales Intelligence | Pro | Commercial analysis can require reasoning across product, pricing, and customer records. |
| Procurement Analyst | Pro | Supplier assessments can require comparing contract terms and interpreting policy across several documents. |

[Google Cloud model selection guidance](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-chat-agent#create_a_chat_agent_using_the_flow_builder)

#### Chat agent implementation patterns

| Pattern | Configuration | When to pick it | Nordic Retail Group example |
|---|---|---|---|
| Single-step chat agent | One agent node with its own instructions, sources, and tools. | One role can handle the conversation and produce the answer. | HR Advisor retrieves the travel policy and answers an employee's reimbursement question with a citation. |
| Multi-step chat agent | A root node delegates to native subagent nodes configured in the same agent. | Distinct responsibilities need their own instructions, and the root can combine their findings into one answer. | Procurement Analyst asks Contract Specialist to find renewal terms and Supplier Risk Specialist to assess performance, then summarizes both findings. |
| Workflow chat agent | A conversational root orchestrates published workflows or remote ADK agents. | A chat request needs to hand off to a separately maintained process or code-based specialist. | A renewal chat agent starts a published supplier renewal workflow that gathers evidence and routes it for human review. It could also call a remote ADK agent for deterministic scoring. |

Start with one node for a focused role. Add native subagents when dividing the work makes each specialist easier to configure and test. Choose a workflow chat agent when the conversation needs to reuse a published process or deployed ADK agent. [Google Cloud chat agent overview](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/chat-agents) · [Google Cloud workflow chat agent guide](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-workflow-chat-agent)

### Workflow Agents

The [workflow architecture guide](../workflows/README.md) compares conversational agents with configured workflows and explains how triggers, steps, and approval gates fit together.

Workflows automate multi-step business processes
using supported triggers, agent steps,
conditions, connector actions, and approvals.

Typical use cases include supplier assessment,
document processing, recurring reporting,
and business process automation.

Available functionality depends on the platform
edition, feature configuration, and connectors.

## Code-Based Agent Development

Custom agents can be developed using ADK and
deployed to Agent Runtime.

A deployed ADK agent can subsequently be
registered with a Gemini Enterprise application,
making it available to authorized employees.

```mermaid
flowchart LR
    A[ADK Source Code]
    B[Agent Runtime]
    C[Gemini Enterprise Registration]
    D[Agent Gallery]
    E[Enterprise User]

    A -->|Deploy| B
    B -->|Register| C
    C --> D
    E --> D
```

Agent Runtime remains responsible for executing
the externally developed agent.

Gemini Enterprise provides the employee-facing
consumption and distribution experience.

### Deployment Considerations

- Same-project or cross-project deployment.
- IAM permissions for agent registration and invocation.
- End-user identity propagation.
- Runtime service account permissions.
- OAuth configuration for downstream systems.
- Independent agent observability.
- Runtime and model consumption costs.
- Agent-specific security controls.

Gemini Enterprise application security settings
should not be assumed to automatically protect
externally hosted agents.

Model Armor protection for custom ADK agents
requires separate implementation.

## Hybrid Agent Architecture

Native workflows and code-based agents can be
combined where supported.

This allows organizations to use managed visual
orchestration for business processes while
delegating specialized tasks to custom agents.

```mermaid
flowchart TD
    U[Enterprise User] --> C[Workflow Chat Agent]
    C --> W[Published Workflow]
    C --> A[Registered ADK Agent]

    W --> T[Connector Actions]
    A --> M[MCP Tools]
    A --> P[Custom Business Logic]
```

This pattern is appropriate when native platform
capabilities satisfy most requirements but selected
tasks require custom implementation.

## Agent Distribution and Governance

The Agent Gallery provides a centralized
environment for discovering available agents.

Agents may originate from:

- Google-managed offerings.
- Employee-created chat agents.
- Organizational workflows.
- Administrator-registered custom agents.
- Third-party Marketplace providers.

Administrative controls govern agent sharing,
publication, access, and feature availability.

Publishing an agent and distributing it to
other employees are distinct considerations.

### Logical security architecture

Enterprise employees enter through the identity layer. Agent interactions can then reach indexed content, live source systems, or both, depending on the integration.

| Layer | Controls |
|---|---|
| 1 — Identity | Google Identity or Workforce Identity Federation establishes who is signing in. |
| 2 — Platform authorization | Application IAM, licensing, and resource permissions determine access to the platform and its resources. |
| 3 — AI interaction security | Model Armor can screen inputs and outputs on supported and configured interaction paths. |
| 4 — Agent governance | Agent sharing, skill approval, tool permissions, and human-in-the-loop steps govern who can use capabilities and when a workflow needs review. |
| 5a — Indexed data | Data store IAM and document-level ACLs govern indexed content where supported and configured. |
| 5b — Source systems | OAuth and source-system permissions govern live access. For BigQuery, review IAM, row-level policies, and column-level controls. |
| Cross-cutting controls | Audit logging, encryption, data residency, and monitoring apply according to the services and deployment paths in scope. |

This is a logical model for design and review. For each agent and integration, verify which controls apply, where they are enforced, and which identity reaches the data or tool.

### Authorization layers

| Layer | What it controls |
|---|---|
| Application access | Who can sign in to the Gemini Enterprise application. |
| Agent access | Who can discover a particular agent and who can invoke it, based on its visibility and access settings. |
| Data and tool authorization | Which records the agent can retrieve and which downstream operations it can perform, subject to the permissions of the identity used by the connector or tool. |

A grant at one layer does not automatically grant access at another.
For example, an NRG employee may be able to sign in to Gemini
Enterprise but lack access to the Procurement Analyst. An employee
who can invoke it may still be unable to retrieve a restricted
contract or perform a supplier-system operation. Verify application
access, agent discovery and invocation, and downstream read and action
permissions separately when testing a rollout.

## Marketplace and Interoperability

Marketplace agents extend the platform through
specialized third-party capabilities.

A2A provides a standardized mechanism for
communication between agents.

MCP provides standardized access to tools,
resources, and contextual information.

These protocols serve complementary purposes.

An agent accessible through A2A may internally
use MCP tools to perform its tasks.

## Architectural Decision Framework

| Requirement | Implementation Pattern |
|---|---|
| Enterprise knowledge retrieval | Native search |
| Extended research tasks | Deep Research |
| Curated document analysis | Gemini Notebook |
| Reusable organizational instructions | [Skills in the Gemini Enterprise assistant](skill-execution.md) |
| Specialized conversational assistant | Chat agent |
| Multi-step process automation | Workflow Builder |
| Proprietary logic and custom tools | ADK |
| Third-party specialist capability | Marketplace |

Prefer native managed capabilities when they
satisfy functional and governance requirements.

Introduce custom development when specialized
logic, unsupported integrations, operational
control, or orchestration requirements justify
the additional engineering effort.

## Nordic Retail Group Architecture

The initial implementation uses native Gemini
Enterprise capabilities and Cloud Storage-based
enterprise knowledge.

Custom chat agents and workflows extend this
foundation with departmental capabilities.

A code-based ADK extension represents an
additional deployment pattern rather than
a prerequisite for the managed solution.

## References

https://docs.cloud.google.com/gemini/enterprise/docs/agents-overview

https://docs.cloud.google.com/gemini/enterprise/docs/agent-gallery

https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder

https://docs.cloud.google.com/gemini/enterprise/docs/register-and-manage-an-adk-agent

https://docs.cloud.google.com/gemini/enterprise/docs/configure-cross-project-adk-agents

https://docs.cloud.google.com/gemini/enterprise/docs/register-and-manage-marketplace-agents
