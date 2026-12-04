
# Enterprise Workflow Automation

## Overview

The Nordic Retail Group solution uses Gemini Enterprise
Workflow Builder to implement structured business process
automation using managed AI capabilities.

Unlike conversational agents, workflows define explicit
execution sequences, data dependencies, and conditional
routing between individual steps.

## Workflow Components

| Component | Responsibility |
|---|---|
| Trigger | Initiates workflow execution |
| Gemini Agent | Retrieval, reasoning, and content generation |
| Variable | Transfers information between steps |
| JSON Schema | Defines structured output contracts |
| Condition | Controls execution paths |
| Filter | Selects matching records |
| Loop | Iterates over collections |
| Human Approval | Requires human intervention |
| Connector Action | Performs operations in external systems |

## Trigger Patterns

Workflow Builder supports manual, scheduled,
and connector-dependent event triggers.

Manual triggers accept input parameters for
on-demand business processes.

Scheduled triggers support recurring operations.

Event triggers initiate workflows based on
supported external system events.

## Supplier Renewal Workflow

The flagship implementation evaluates supplier
contracts and risk before generating procurement
recommendations.

### Configuration Resources

- [Workflow Configuration](supplier-renewal/configuration.yaml)
- [Node Instructions](supplier-renewal/instructions/)
- [Output Schemas](supplier-renewal/schemas/)

The YAML file is a project-specific configuration
manifest for documentation and manual reproduction.

It is not a native Gemini Enterprise import format.

### Architecture recorded in the manifest

```mermaid
flowchart TD
    T[Manual Trigger] --> R[Retrieve Supplier Information]
    R -->|Structured JSON| A[Assess Supplier Risk]
    A -->|Structured JSON| V{Assessment Valid}
    V -->|No| M[Report Missing Information]
    V -->|Yes| C{Risk Classification}
    C -->|High or Critical| P[Remediation Plan]
    C -->|Low or Moderate| N[Renewal Recommendation]
```

## Native human intervention

Workflow Builder can pause a run to collect an answer or wait for a review decision. [Google Cloud human-in-the-loop steps](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/use-hitl-steps)

| Component | Purpose | Supplier renewal example |
|---|---|---|
| Request info | Collect missing information and pass the response to a later step. | If NorthSupply's delivery score is missing, ask the employee for the score and its source. Validate both before running the assessment again. If the score is still unavailable, report insufficient data. |
| Approval | Wait for a human decision before continuing. | After drafting a NorthSupply renewal report, ask the procurement lead to review it. On approval, release the report to the intended audience. On rejection, hold it for revision. Approval to share the report covers distribution only. |

The [workflow manifest](supplier-renewal/configuration.yaml) records the retrieval, assessment, and branching steps. The [review and finalization instructions](supplier-renewal/instructions/) document additional review stages. The manifest does not describe the approval node or its transitions, so verify those in the deployed workflow before reproducing the approval path.

## Structured Data Contracts

Gemini Agent nodes can produce structured JSON
rather than exclusively natural-language output.

The supplier renewal workflow uses JSON schemas
to define the information exchanged between
retrieval, assessment, and routing steps.

This enables downstream conditions to reference
individual fields rather than interpret free text.

Schema-conforming output does not independently
guarantee factual correctness.

## Separation of Responsibilities

The retrieval node accesses enterprise knowledge
and produces structured supplier information.

The risk assessment node consumes that information
without requiring another retrieval operation.

Condition nodes evaluate structured output variables
and select the applicable execution path.

Specialized report nodes produce recommendations
appropriate to the assessed supplier risk.

## Orchestration Model

The workflow uses explicitly configured
execution dependencies and conditional routing.

Individual Gemini Agent nodes remain probabilistic.

Deterministic workflow control should therefore
be distinguished from deterministic calculations
or verified factual correctness.

## Knowledge and Tool Configuration

Enterprise data sources are enabled only for nodes
requiring authoritative business information.

The calculation node operates on upstream
structured inputs.

This reduces unnecessary retrieval operations
and establishes clearer node responsibilities.

## Architectural Decisions

### AD-W01: Explicit workflow orchestration

Use configured execution steps for business
processes that require predictable sequencing.

Use conversational agents for flexible,
model-driven interactions.

### AD-W02: Structured inter-node communication

Use JSON schemas to define the information
exchanged between workflow nodes.

This supports explicit variable passing
and conditional evaluation.

### AD-W03: Separation of retrieval and reasoning

Retrieve authoritative business information
before performing supplier risk assessment.

Pass structured information between nodes
rather than repeatedly retrieving the same data.

### AD-W04: Conditional business processing

Route high-risk and critical-risk suppliers
to remediation planning.

Route low-risk and moderate-risk suppliers
to a standard renewal review.

### AD-W05: Incomplete information handling

Prevent incomplete assessments from entering
the normal renewal recommendation path.

### AD-W06: Managed-first implementation

Use native Gemini Enterprise orchestration
without deploying a separate workflow engine.

Custom tools or code-based agents can extend
the implementation when required.

## References

- [Workflow Builder](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder)
- [Workflows Overview](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/workflows)
- [Create a Workflow](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/create-workflows)
- [Flow Control](https://docs.cloud.google.com/gemini/enterprise/docs/workflow-builder/flow-control-steps)


## Conversational Workflow Invocation

The published Supplier Renewal Workflow is
accessible directly from Gemini Enterprise chat
through an explicit @-mention.

The manual trigger defines the workflow input
parameters and supports on-demand execution.

Employees can initiate a structured business
process without navigating to the workflow editor.

Chat invocation uses the workflow's configured validation and conditional routing. Review the deployed approval path separately.

A dedicated Workflow Chat Agent can provide
advanced orchestration across published workflows
and remote ADK agents.

This capability is not implemented in the current
trial environment.
