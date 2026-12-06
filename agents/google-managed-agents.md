
# Google-Managed Agents and Productivity Capabilities

## Overview

Gemini Enterprise provides prebuilt agents and
productivity capabilities alongside enterprise
search, custom agents, and workflow automation.

Organizations can adopt these managed capabilities
without implementing their own agent orchestration,
retrieval tools, or user-facing applications.

## Agent Ecosystem

Gemini Enterprise supports several agent delivery
patterns:

| Pattern | Description |
|---|---|
| Made by Google | Prebuilt managed capabilities |
| Chat agents | Configurable conversational agents |
| Workflow agents | Multi-step business processes |
| Code-based agents | Externally developed and registered agents |
| Marketplace agents | Third-party agent offerings |

The Agent Gallery provides a centralized discovery
and consumption layer for available agents.

Administrative feature controls determine which
capabilities are exposed through an application.

### Component responsibilities

| Component | Responsibility | How it fits |
|---|---|---|
| Gemini Enterprise | Employee experience, enterprise search, and agent use | Employees search connected company data, ask questions, and use agents available in their organization. [Gemini Enterprise overview](https://docs.cloud.google.com/gemini/enterprise/docs) |
| Workflow Builder | Visual no-code and low-code agent development | Authors create chat agents and multi-step workflows using natural language or a visual editor. They can configure triggers, test steps, and publish the result from the web app. [Workflow Builder overview](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder) |
| Agent Gallery | Agent discovery and distribution | Employees browse and launch agents they can access. The Gallery is where users find a published agent. Workflow Builder is where authors create and edit it. [Agent Gallery guide](https://docs.cloud.google.com/gemini/enterprise/docs/agent-gallery) |
| Gemini Enterprise Agent Platform | Developer platform for building and operating agents | Engineering teams use its development, deployment, governance, and monitoring services. Gemini Enterprise provides the employee experience, while Agent Platform supports the engineering lifecycle behind custom deployments. [Agent Platform overview](https://docs.cloud.google.com/gemini-enterprise-agent-platform/overview) |
| Agent Development Kit (ADK) | Code-based agent development framework | Developers define agent behavior, tools, and orchestration in code. Workflow Builder offers visual and natural-language authoring for workflows that fit its supported steps. [ADK overview](https://docs.cloud.google.com/gemini-enterprise-agent-platform/build/adk) |
| Agent Runtime | Managed execution environment for deployed agents | Agent Runtime hosts and scales deployed agents built with ADK or other supported tools. ADK defines the agent's behavior. Agent Runtime executes it as one service within Agent Platform. [Agent Platform agents overview](https://docs.cloud.google.com/gemini-enterprise-agent-platform/agents) |
| A2A | Communication between agents | A calling agent can delegate work to an A2A-compatible specialist and receive updates or results. See the protocol comparison below. |
| MCP | Tool and context integration | An AI application or agent can invoke tools and access context exposed by an MCP server. See the protocol comparison below. |

For a hypothetical Nordic Retail Group supplier review, a procurement lead
could use Workflow Builder to create a checklist workflow and publish it
for colleagues to find in Agent Gallery. If the review needs custom
scoring logic, developers could build a specialist in ADK, deploy it on
Agent Runtime, and register it with Gemini Enterprise. A2A can support
delegation to an A2A-compatible specialist, and MCP can give the specialist
access to a supplier data tool.

### Marketplace integration and agent protocols

Gemini Enterprise administrators can add eligible Google Cloud Marketplace
agents that use the Agent2Agent (A2A) protocol. Google documents this
integration as a preview. [Google Cloud Marketplace integration guide](https://docs.cloud.google.com/gemini/enterprise/docs/register-and-manage-marketplace-agents)

| Dimension | MCP | A2A |
|---|---|---|
| Full name | Model Context Protocol | Agent2Agent Protocol |
| Primary purpose | Connect AI applications to tools and context | Enable communication and collaboration between agents |
| Typical interaction | Invoke a tool or retrieve context | Delegate work or exchange messages with another agent |
| Example | An agent calls a BigQuery query tool exposed through MCP | An agent delegates supplier analysis to a specialist agent |
| Main abstractions | Tools, resources, and prompts | Agent cards, messages, tasks, and artifacts |

The protocols are complementary. In a hypothetical Nordic Retail Group
workflow, an assistant could delegate supplier analysis to a specialist
over A2A. The specialist could use an MCP tool to query BigQuery and return
its findings to the assistant over A2A.

[MCP specification](https://modelcontextprotocol.io/specification) · [A2A specification](https://a2a-protocol.org/latest/specification/)

## Deep Research

Deep Research provides managed research orchestration
for complex information-gathering tasks.

### Logical Architecture

```mermaid
flowchart TD
    U[Research Objective] --> P[Research Plan]
    P --> H[User Review]
    H --> R[Managed Research Execution]
    E[Enterprise Data Stores] --> R
    W[Google Search] --> R
    R --> S[Research Synthesis]
    S --> O[Cited Research Report]
```

### Capabilities

- Research planning and decomposition.
- User review before research execution.
- Retrieval from indexed enterprise knowledge.
- Optional public web grounding.
- Multi-stage information gathering.
- Research synthesis with source citations.

### Enterprise Use Cases

- Strategic market research.
- Competitive intelligence.
- Customer opportunity analysis.
- Industry and regulatory research.
- Supplier and procurement intelligence.

### Architectural Considerations

Deep Research is appropriate when a business task
requires extended investigation rather than a
single conversational answer.

The employee-facing capability should be
distinguished from developer-facing Deep Research
Agent APIs available through Agent Platform.

Source selection, administrative configuration,
edition-specific quotas, and information governance
should be considered during enterprise adoption.

## Gemini Notebook for Business

Gemini Notebook provides focused analysis over
a curated collection of documents and other
supported sources.

### Logical Architecture

```mermaid
flowchart LR
    D[Original Documents] -->|Import| N[Notebook Sources]
    N --> G[Source-Grounded Analysis]
    G --> C[Interactive Chat]
    G --> A[Generated Artifacts]
    G --> K[Research Notes]
```

### Enterprise Use Cases

- Contract and supplier analysis.
- Project-specific knowledge collections.
- Employee onboarding.
- Product documentation analysis.
- Research and knowledge sharing.

### Source Lifecycle

Notebook imports create separate source instances.

Changes to the original enterprise documents are
not automatically reflected in imported copies.

Organizations should account for source ownership,
sharing permissions, information duplication,
retention, and document freshness.

Notebook source permissions should not be assumed
to remain synchronized with the original source.

## Nordic Retail Group demonstration scenarios

These scenarios give reviewers two tasks to compare. Market expansion
research combines corporate context with external sources. Supplier
analysis uses a fixed set of procurement documents. The scenarios
describe the intended inputs. See the [initial trial observations](../configuration/platform-setup.md#initial-trial-observations)
for the scope of the initial smoke tests.

### Deep Research

Use case:
Strategic market expansion research combining
internal business information with public market
intelligence.

Enterprise context:
- Corporate strategy.
- Product portfolio.
- Customer profiles.

### Gemini Notebook

Notebook: NRG Supplier Intelligence

Knowledge scope:
- Supplier onboarding policy.
- Supplier risk framework.
- NorthSupply contract.
- Baltic Logistics contract.
- Supplier evaluation report.

The notebook provides a focused procurement
analysis environment independent of the wider
enterprise retrieval scope.

**Demo artifact.** The [Supplier Governance presentation](../demo/managed-agents/Supplier%20Governance%20presentation%20-%20Gemini%20Notebook%20export.pdf) is a Gemini Notebook PDF export that illustrates this scenario. The exact generation prompt and settings weren’t recorded.

## Capability Selection

The [enterprise search and notebook comparison](../architecture/managed-rag.md#enterprise-search-and-notebooks)
explains when to use company-wide retrieval or a curated notebook.

These recommendations describe how Nordic Retail Group could implement each use case.

| Business requirement | Recommended approach | Why it fits |
|---|---|---|
| Answer employee policy questions | Enterprise Search | Search connected HR policies and cite the source for answers such as a travel reimbursement limit. |
| Research market expansion opportunities | Deep Research | Plan a multi-step investigation and synthesize internal strategy and public market evidence into a cited report. |
| Analyze a collection of supplier contracts | Gemini Notebook for business | Keep the analysis scoped to selected contracts and supporting procurement documents. |
| Reuse organizational instructions | [Skills](../architecture/skill-execution.md) | Package instructions such as NRG's proposal review method for reuse in the Gemini Enterprise assistant. |
| Provide a dedicated HR assistant | Chat agent | Give employees a dedicated conversational entry point with HR-specific instructions and approved knowledge sources. |
| Automate supplier renewal assessment | Workflow Builder | Define repeatable steps to gather contract details, apply a checklist, and route the assessment for human review. |
| Implement complex proprietary business logic | ADK agent | Put bespoke rules or orchestration in code so developers can test and version them. |
| Integrate a specialized vendor agent | Marketplace / A2A | Use an eligible Marketplace offering or register a compatible vendor agent through A2A where supported. |

## Architectural Decisions

### Adopt prebuilt capabilities where appropriate

Start with the highest-level managed capability that meets the customer's
requirements. Introduce custom engineering when it adds meaningful value,
such as testable proprietary scoring logic that the supported workflow
steps cannot express.

### Separate enterprise retrieval from curated analysis

Use connected data stores for centralized enterprise
knowledge retrieval.

Use notebooks for focused document collections
where independent source copies and their lifecycle
are appropriate.

## References

https://docs.cloud.google.com/gemini/enterprise/docs/agents-overview

https://docs.cloud.google.com/gemini/enterprise/docs/research-assistant

https://docs.cloud.google.com/gemini/enterprise/docs/access-notebooklm

https://docs.cloud.google.com/gemini/enterprise/docs/choose-product
