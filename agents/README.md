# Gemini Enterprise Agents

The three departmental chat agents share the managed enterprise data store. Their designs progress from one retrieval node to attached context and then specialist delegation. The [agent architecture guide](../architecture/agent-ecosystem.md) explains when to choose each pattern and how to configure it in Workflow Builder.

| Agent | Pattern | Model |
|---|---|---|
| [HR Advisor](#nrg-hr-advisor) | One node using managed retrieval | Flash |
| [Sales Intelligence](#nrg-sales-intelligence) | One node with managed retrieval and an attached template | Pro |
| [Procurement Analyst](#nrg-procurement-analyst) | Coordinating root with two native specialists | Pro root, Flash contract specialist, Pro risk specialist |

## Architecture

```mermaid
flowchart TD
    U[Employee] --> GE[Gemini Enterprise]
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
```

All three use the visual designer and operate in an advisory capacity without external actions. Their Markdown instructions support manual reproduction. They are behavioral guidance and provide no document-level access boundary. See [security and governance](../security/README.md) for sharing, authorization, and approval controls. No recurring schedules are configured.

## NRG HR Advisor

The [HR Advisor instructions](hr-advisor/instructions.md) cover employee handbooks, leave, travel, remote work, onboarding, and approval policies. The shared store supplies authoritative facts. Flash is suitable for routine lookups. The agent uses no attached files or subagents.

**Try it.** “Compare annual leave policies in Sweden and Germany.”

## NRG Sales Intelligence

The [Sales Intelligence instructions](sales-intelligence/instructions.md) use the shared store for customer, product, pricing, and policy facts. The attached [account briefing template](sales-intelligence/knowledge/account-briefing-template.md) supplies a consistent output format. Pro supports synthesis across multiple sources. Proposal review methodology is adapted from the employee skill and expressed in the agent's own instructions.

**Try it.** “Prepare an account briefing for Alpine Retail and identify proposal risks.”

## NRG Procurement Analyst

The [root agent](procurement-analyst/instructions.md) delegates contract terms, deadlines, and obligations to the [Contract Specialist](procurement-analyst/subagents/contract-specialist.md). The [Supplier Risk Specialist](procurement-analyst/subagents/supplier-risk-specialist.md) assesses performance and remediation. The root combines their findings and identifies applicable approvals. Delegation is model-driven. For configured branches and structured handoffs, see the [Supplier Renewal Workflow](../workflows/README.md).

The risk specialist reuses the skill's methodology in its instructions. Its calculations are model-generated because this design does not call the installed skill or its Python helper. The source instructions describe independent checks for arithmetic and threshold errors.

**Try it.** “Prepare a NorthSupply renewal assessment with notice deadlines, risk, remediation, and approval requirements.”

## Registered agent comparison

| Dimension | [BigQuery Data Agent](../integrations/README.md#direct-a2a-integration) | [Commercial Calculator](commercial-calculator/README.md) |
|---|---|---|
| Development and hosting | Google-managed BigQuery Conversational Analytics | Custom Python ADK on Agent Runtime |
| Registration | Direct A2A using an Agent Card | Native ADK registration using a Reasoning Engine resource name |
| Primary capability | Live SQL analytics over selected sources | Deterministic profitability and approval calculations |
| Agent Gateway required for the selected path | No | No |

See [Google-managed agents](google-managed-agents.md) for the Deep Research and notebook scenarios.
