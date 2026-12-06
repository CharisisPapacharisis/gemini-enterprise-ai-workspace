
# Enterprise Reference Architecture

## Business Context

Nordic Retail Group is a fictional enterprise with
2,000 employees operating across five European markets.

The solution provides a centralized AI workspace for
enterprise knowledge retrieval, employee productivity,
business analytics and governed process automation.

## Logical Architecture

```mermaid
flowchart TD
    U[Enterprise Employees] --> GE[Gemini Enterprise]

    GE --> CA[Core Assistant]
    GE --> GA[Google-Managed Agents]
    GE --> NA[No-Code Agents]
    GE --> WB[Workflow Builder]
    GE --> SK[Reusable Skills]
    GE --> EA[Registered A2A Agent]

    CA --> R[Managed Enterprise Retrieval]
    NA --> R
    WB --> R

    R --> DS[Enterprise Data Store]
    CS[Cloud Storage] --> DS

    EA --> BQA[BigQuery Data Agent]
    BQA --> BQ[BigQuery]

    WB --> H[Human Approval]

    MA[Model Armor] -.-> CA
    GOV[Agent and Skill Governance] -.-> GE

    GE -->|Native ADK registration| ADK[Commercial Calculator on Agent Runtime]
```

## Architecture Layers

| Layer | Components |
|---|---|
| Experience | Gemini Enterprise employee workspace |
| Intelligence | Core Assistant, managed agents, specialized agents |
| Orchestration | Workflow Builder and native subagents |
| Extensibility | Skills, A2A, ADK |
| Knowledge | Managed enterprise search and document indexing |
| Analytics | BigQuery and Conversational Analytics |
| Security | IAM, Model Armor, sharing governance, human approval |
| Infrastructure | Managed Google Cloud services and Terraform |

## Technology Selection

| Requirement | Recommended capability |
|---|---|
| General enterprise questions | Core Assistant |
| Internal document retrieval | Managed enterprise search |
| Document-focused research | Gemini Notebook |
| Multi-source research | Deep Research |
| Reusable domain instructions | Skills |
| Department-specific assistant | No-code chat agent |
| Predictable multi-step process | Workflow Builder |
| Structured business analytics | BigQuery Data Agent |
| Independent agent interoperability | A2A |
| Standardized external tool access | MCP |
| Complex custom business logic | ADK |
| Custom AI application security | Model Armor API and application middleware |

## Deployment Patterns

### Managed-first

Use native Gemini Enterprise capabilities for
enterprise search, research, employee assistants,
skills and supported workflows.

### Hybrid

Extend Gemini Enterprise through specialized
external agents and managed integrations.

The implemented BigQuery A2A integration
demonstrates this pattern.

### Custom

Use ADK and managed agent runtimes when
requirements exceed native platform capabilities.

Custom agents introduce additional deployment,
security, observability and maintenance responsibilities.

## Production Considerations

A production implementation requires validation of:

- Enterprise identity and group management.
- Document and source-system authorization.
- Data residency and encryption requirements.
- Agent distribution and lifecycle governance.
- Service quotas and capacity requirements.
- Operational monitoring and support.
- Agent-specific security boundaries.

The current implementation is a synthetic,
single-user proof of concept rather than
a production-ready enterprise deployment.

## Detailed Architecture

Start with the design that matches the part of the system you are changing.

- [Agent ecosystem](agent-ecosystem.md) covers agent development options, deployment and authorization.
- [Managed enterprise retrieval](managed-rag.md) traces document ingestion and query-time retrieval, including document-level access controls.
- [Skill execution](skill-execution.md) explains how skills are packaged, invoked and versioned.

For examples and configuration, see the component guides below.

- [Agents](../agents/README.md)
- [Skills](../skills/README.md)
- [Workflows](../workflows/README.md)
- [Integrations](../integrations/README.md)
- [Security](../security/README.md)
