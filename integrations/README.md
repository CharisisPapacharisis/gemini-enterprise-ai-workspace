
# Enterprise Integrations and Structured Analytics

## Overview

The Nordic Retail Group solution combines unstructured
enterprise knowledge with structured analytical data
through Gemini Enterprise and BigQuery.

Corporate documents are available through managed
enterprise retrieval, while structured business
analytics are provided by a specialized BigQuery
Conversational Analytics data agent.

The analytical agent is registered directly with
Gemini Enterprise using the Agent-to-Agent (A2A)
integration mechanism.

## Implementation Status

| Capability | Status |
|---|---|
| Cloud Storage enterprise retrieval | Implemented |
| Terraform-managed BigQuery infrastructure | Implemented |
| Synthetic analytical dataset | Implemented |
| BigQuery Conversational Analytics | Implemented |
| Business glossary and semantic context | Implemented |
| Verified SQL queries | Configured |
| Parameterized analytical queries | Configured |
| Agent Registry registration | Implemented |
| Direct A2A registration in Gemini Enterprise | Implemented |
| Analytical invocation from Gemini Enterprise | Demonstrated |
| Agent Gateway | Not deployed |
| Native BigQuery federated connector | Blocked by identity prerequisite |
| Combined document and analytical orchestration | Outside implementation scope |

## Solution Architecture

```mermaid
flowchart TD
    U[Enterprise Employee] --> G[Gemini Enterprise]

    G -->|Company Data Search| R[Managed Enterprise Retrieval]
    R <--> I[Document Search Index]
    C[Cloud Storage] --> I

    G -->|Explicit Agent Invocation via A2A| A[NRG Analytics Data Agent]

    M[Business Instructions and Metadata] --> A
    V[Verified SQL Queries] --> A

    A <--> Q[BigQuery Execution Engine]
    Q --> D[NRG Analytics Dataset]

    A -.-> REG[Agent Registry]
```

The implementation provides two independently
accessible information paths within Gemini Enterprise.

Enterprise retrieval provides corporate policies,
contracts, and organizational knowledge.

The registered analytical agent provides live
structured analytics through BigQuery.

Agent Registry supports agent registration and
discovery but is not part of the direct A2A
execution path in this implementation.

## Integration Patterns

| Pattern | Primary Responsibility |
|---|---|
| Indexed retrieval | Search and retrieve enterprise documents |
| Federated query | Access structured data directly at the source |
| Specialized data agent | Domain-specific natural-language analytics |
| A2A | Communication between independently managed agents |
| MCP | Exposure and consumption of tools and capabilities |

The selected integration pattern depends on
business requirements, security constraints,
source capabilities, and operational complexity.

## BigQuery Infrastructure

Analytical infrastructure is provisioned
using Terraform.

### Managed Resources

- BigQuery API configuration.
- Analytics dataset.
- Four structured business tables.
- Dataset-level read permissions.
- Project-level query execution permissions.
- Conversational Analytics service prerequisites.
- Agent Registry API configuration.

### Configuration

| Parameter | Value |
|---|---|
| Dataset | nrg_analytics |
| Dataset location | europe-north1 |
| Gemini Enterprise location | Global |
| Infrastructure management | Terraform |
| Data population | SQL seed script |
| Data classification | Synthetic |
| Query execution | BigQuery on-demand |

The regional BigQuery dataset location does not
independently establish an EU-only AI processing
boundary for Gemini Enterprise.

## Analytical Data Model

```mermaid
erDiagram
    CUSTOMERS ||--o{ SALES_TRANSACTIONS : purchases
    PRODUCTS ||--o{ SALES_TRANSACTIONS : contains

    CUSTOMERS {
        STRING customer_id PK
        STRING customer_name
        STRING country
    }

    PRODUCTS {
        STRING product_id PK
        STRING product_name
        STRING category
        NUMERIC list_price_eur
    }

    SALES_TRANSACTIONS {
        STRING transaction_id PK
        DATE transaction_date
        STRING customer_id FK
        STRING product_id FK
        INTEGER quantity
        NUMERIC unit_price_eur
        NUMERIC discount_pct
        NUMERIC unit_cost_eur
    }

    SUPPLIER_PERFORMANCE {
        STRING supplier_id
        STRING supplier_name
        DATE reporting_month
        INTEGER orders_delivered
        INTEGER orders_on_time
        INTEGER defective_units
        INTEGER units_received
    }
```

The keys represent logical relationships rather
than enforced relational constraints.

Customer, supplier, and product identifiers
align with the existing synthetic enterprise
knowledge base.

Sales transactions represent a limited reporting
period from September to November 2026 rather
than complete company financial history.

## Business Metric Definitions

| Metric | Definition |
|---|---|
| Gross Sales | Quantity multiplied by unit price |
| Net Revenue | Gross sales after applying discount |
| Cost of Goods Sold | Quantity multiplied by unit cost |
| Gross Profit | Net revenue minus cost of goods sold |
| Gross Margin % | Gross profit divided by net revenue, multiplied by 100 |
| On-Time Delivery % | On-time orders divided by delivered orders, multiplied by 100 |
| Defect Rate % | Defective units divided by received units, multiplied by 100 |

Discount percentages use a 0-100 scale.

Aggregated gross margin is calculated using
total gross profit divided by total net revenue.

Individual transaction margin percentages
should not be averaged to calculate total margin.

Operational delivery metrics are distinct from
the composite supplier risk score documented
in the procurement framework.

## BigQuery Conversational Analytics

### Data Agent Architecture

The NRG Analytics Data Agent provides a curated
analytical interface over selected BigQuery tables.

```mermaid
flowchart TD
    U[Analytical Question] --> A[BigQuery Data Agent]

    S[Selected Knowledge Sources] --> A
    M[Table and Column Metadata] --> A
    I[Business Instructions] --> A
    G[Business Glossary] --> A
    V[Verified SQL Queries] --> A

    A --> Q[SQL Execution]
    Q <--> B[BigQuery Tables]
    Q --> R[Analytical Response]
```

The data agent combines metadata, business
terminology, analytical instructions, and
reference SQL to support natural-language
business analytics.

### Semantic Context

| Layer | Responsibility |
|---|---|
| Source metadata | Table and column descriptions |
| Selected knowledge sources | Analytical source scope |
| Business glossary | Organizational terminology |
| Agent instructions | Business logic and calculation rules |
| Verified queries | Reference SQL for defined questions |

Technically valid SQL does not necessarily
represent correct business logic.

Explicit semantic context reduces ambiguity
in metric definitions, aggregation rules,
table relationships, and business terminology.

### Verified Queries

The analytical implementation includes reference
SQL for:

- Net revenue and gross margin by customer.
- Transaction-level gross margin exceptions.
- Monthly supplier delivery and quality performance.
- Parameterized supplier performance analysis.

Verified queries provide predefined SQL
implementations for supported business questions.

Parameterized queries allow reusable analytical
logic to accept values derived from user requests.

Verified queries do not guarantee that all
subsequently generated SQL is correct.

### Policy Context

The analytical agent includes a reference snapshot
of selected commercial policy thresholds:

- Minimum gross margin: 18 percent.
- CFO approval for discounts above 30 percent.

These values are maintained as agent-specific
analytical context.

They are not dynamically retrieved from the
enterprise document index.

The policy snapshot must be maintained when
authoritative enterprise policies change.

The analytical dataset does not contain records
of commercial approvals. Identifying a threshold
exception does not establish that a transaction
was unauthorized.

## Direct A2A Integration

The BigQuery data agent is registered directly
with Gemini Enterprise using its A2A agent
registration capability.

```mermaid
sequenceDiagram
    participant U as Employee
    participant G as Gemini Enterprise
    participant A as BigQuery Data Agent
    participant B as BigQuery

    U->>G: Explicitly invoke analytical agent
    G->>A: A2A analytical request
    A->>B: Execute analytical SQL
    B-->>A: Query results
    A-->>G: Analytical response
    G-->>U: Business findings
```

The diagram represents logical communication
rather than the internal implementation details
of the managed Google services.

The integration allows employees to access
structured analytics through the Gemini Enterprise
interface without deploying a custom analytical
backend.

### Agent Registration

The BigQuery data agent is also registered in
Agent Registry.

For the actual Gemini Enterprise integration,
direct A2A registration was selected instead of
the Agent Registry and Gateway import path.

The agent is invoked explicitly through the
Gemini Enterprise agent selection mechanism.

## Agent Registry vs Agent Gateway

| Component | Responsibility |
|---|---|
| Agent Registry | Registration, discovery, and management of agents |
| Agent Gateway | Managed connectivity and centralized traffic governance |
| A2A | Communication with independently managed agents |
| OAuth | Authentication and delegated access |
| IAM | Authorization against protected resources |

Two integration architectures were considered.

### Registry and Gateway

```mermaid
flowchart LR
    G[Gemini Enterprise] --> GW[Agent Gateway]
    GW --> A[Registered Data Agent]
    A --> B[BigQuery]
    REG[Agent Registry] -.-> GW
```

This pattern supports centralized governance
and managed routing across agent capabilities.

It was not deployed in the current POC.

### Direct A2A

```mermaid
flowchart LR
    G[Gemini Enterprise] <-->|A2A| A[BigQuery Data Agent]
    A --> B[BigQuery]
```

Direct registration was selected to demonstrate
agent interoperability without introducing
additional gateway infrastructure.

This is the implemented integration pattern.

## MCP Integration Patterns

Google provides managed MCP capabilities for
BigQuery and Conversational Analytics.

Relevant endpoints include:

- https://bigquery.googleapis.com/mcp
- https://geminidataanalytics.googleapis.com/mcp

The BigQuery MCP server exposes metadata
discovery and SQL capabilities.

Conversational Analytics MCP exposes
capabilities for interacting with specialized
analytical agents.

A2A and MCP address different integration
requirements.

A2A delegates tasks to independent agents,
while MCP exposes supported capabilities
through a standardized tool interface.

No additional custom MCP server is deployed
in this implementation.

## Native Federated Connector

The original architecture considered the native
Gemini Enterprise federated BigQuery connector.

```mermaid
flowchart LR
    G[Gemini Enterprise] --> C[BigQuery Connector]
    C --> M[Managed BigQuery MCP Server]
    M --> B[BigQuery]
```

Federated access allows analytical queries
against BigQuery without ingesting transactional
rows into a document search index.

### Deployment Constraint

Configuring Google Identity for the native
federated connector returned the following error:

> Project's GCP Organization is not associated
> with a Cloud Identity customer id.

The personal-account GCP environment does not
satisfy this enterprise identity prerequisite.

The native federated connector was therefore
not deployed.

BigQuery infrastructure and Conversational
Analytics remain available independently.

Direct A2A agent registration was used as
the alternative integration mechanism.

## Identity and Authorization

The intended analytical IAM pattern uses:

| IAM Role | Scope | Purpose |
|---|---|---|
| roles/bigquery.jobUser | Project | Query job execution |
| roles/bigquery.dataViewer | Dataset | Analytical data access |

Additional service permissions support
Conversational Analytics and agent management.

The implementation distinguishes:

- Gemini Enterprise application access.
- Registered agent access.
- Authentication and delegated credentials.
- BigQuery query execution permissions.
- Dataset and table authorization.

The current trial uses a privileged personal
administrator identity.

Narrower IAM grants do not remove existing
administrative privileges.

Least-privilege enforcement for distinct
employee identities has therefore not been
independently demonstrated.

Natural-language instructions restricting an
agent to read-only behavior do not independently
enforce database authorization.

### Production controls for BigQuery Conversational Analytics

The BigQuery data agent queries live sources. BigQuery Conversational Analytics respects applicable data permissions, limits access to the agent's selected knowledge sources, and does not support write operations or DML. These limits apply to Conversational Analytics. The BigQuery MCP connector has its own tool and permission configuration. [Google Cloud security overview](https://docs.cloud.google.com/bigquery/docs/conversational-analytics#security)

| Requirement | BigQuery mechanism |
|---|---|
| Sales employees should see only customers in their region. | Row-level access policies restrict which customer rows each identity can query. |
| Employees should be prevented from viewing product costs. | Column-level access controls restrict the cost columns to authorized identities. |
| Business users should query approved analytical projections. | Authorized views expose selected data without granting direct access to the underlying tables. |
| Sensitive identifiers should be partially hidden. | Dynamic data masking can return a partially masked value to users with the applicable access policy. |
| Analytical requests should reach only designated datasets. | Dataset-level IAM scopes data access for the identity used to run the query. Review inherited permissions as well. |

These are production design options outside the scope of this proof of concept. The trial's administrator identity does not demonstrate how the controls would behave for employees with different permissions.

## Combined Structured and Unstructured Intelligence

Both enterprise document retrieval and BigQuery
analytics are accessible through Gemini Enterprise.

However, they operate as separate execution
contexts in the current implementation.

The general assistant retrieves enterprise
documents, while explicit invocation of the
registered data agent provides analytical results.

Automatic orchestration across both capabilities
was not demonstrated.

Agent registration and agent orchestration are
separate architectural considerations.

A production architecture requiring combined
document and analytical retrieval could introduce:

- Explicit workflow orchestration.
- A compatible conversational orchestrator.
- Custom agent and tool integration.

Additional workflow development was intentionally
excluded from the current POC scope.

## Operational Visibility

BigQuery job history provides an independent
mechanism for inspecting SQL execution.

Relevant operational information includes:

- SQL query text.
- Executing identity.
- Query execution status.
- Bytes processed and billed.
- Available job labels.

Database execution records can distinguish actual
analytical tool execution from model-generated
analytical claims.

## Cost Considerations

BigQuery uses source storage and on-demand
query processing.

The synthetic analytical dataset is intentionally
small to minimize demonstration costs.

Production costs depend on:

- Data storage volume.
- Query frequency and complexity.
- Bytes processed.
- Conversational Analytics consumption.
- Agent and integration service consumption.

No dedicated analytical backend or Agent Gateway
has been deployed.

Budget alerts provide consumption visibility
but do not enforce a hard spending limit.

## Deployment and Reproducibility

BigQuery infrastructure and service prerequisites
are maintained through Terraform.

Synthetic data is populated using reproducible
SQL scripts.

Data agent instructions, glossary terms, and
verified query references are maintained in
the repository.

The data agent and Gemini Enterprise registration
are configured through the managed platform UI.

The configuration YAML is a project-specific
manifest for manual reproduction rather than
a native Google deployment specification.

## Architectural Decisions

### AD-I01: Structured and unstructured separation

Use document retrieval for enterprise knowledge
and native SQL execution for structured analytics.

### AD-I02: Managed-first analytical integration

Use native BigQuery Conversational Analytics
rather than deploying a custom text-to-SQL service.

### AD-I03: Explicit business semantics

Maintain source metadata, calculation rules,
business terminology, and reference SQL.

### AD-I04: Verified analytical queries

Use verified and parameterized queries for
important recurring business questions.

### AD-I05: Infrastructure reproducibility

Provision analytical resources and service
prerequisites through Terraform.

### AD-I06: Direct agent interoperability

Use direct A2A registration for the current POC
without introducing additional gateway infrastructure.

### AD-I07: Environment-aware integration

Respect enterprise identity prerequisites and
select supported alternative integration patterns.

### AD-I08: Source-level authorization

Distinguish agent behavior from enforced database
permissions and source authorization.

### AD-I09: Registration vs orchestration

Treat agent registration, explicit invocation,
and automatic multi-capability orchestration
as distinct architectural concerns.

### AD-I10: Explicit policy snapshot management

Distinguish configured analytical thresholds
from dynamically retrieved enterprise policies.

## Implementation Resources

- [BigQuery Terraform](bigquery/terraform/)
- [Synthetic Data](sql/seed-data.sql)
- [Verified Queries](sql/verified-queries.sql)
- [Parameterized Supplier Query](sql/parameterized-supplier-performance.sql)
- [Data Agent Instructions](bigquery/data-agent/instructions.md)
- [Data Agent Configuration](bigquery/data-agent/configuration.yaml)

## References

- [BigQuery Conversational Analytics](https://docs.cloud.google.com/bigquery/docs/conversational-analytics)
- [BigQuery MCP Server](https://docs.cloud.google.com/bigquery/docs/use-bigquery-mcp)
- [BigQuery IAM](https://docs.cloud.google.com/bigquery/docs/access-control)
- [Gemini Enterprise Documentation](https://docs.cloud.google.com/gemini/enterprise/docs)
- [Agent-to-Agent Protocol](https://a2a-protocol.org/)
- [Model Context Protocol](https://modelcontextprotocol.io/)
