
# NRG Commercial Calculator

## Overview

The NRG Commercial Calculator is a custom
Agent Development Kit (ADK) agent designed
to demonstrate code-based extensibility
within Gemini Enterprise.

The agent combines natural-language reasoning
with deterministic financial calculations
and commercial policy evaluation.

## Architecture

```mermaid
flowchart TD
    U[Enterprise Employee] --> GE[Gemini Enterprise]
    GE -->|Native ADK Registration| RT[Agent Runtime]
    RT --> A[ADK Agent]
    A <--> M[Gemini Model]
    A <--> T[Python Calculation Tool]
    T --> P[Commercial Policy Rules]
```

## Responsibilities

| Component | Responsibility |
|---|---|
| Gemini Enterprise | Employee-facing interaction |
| Agent Runtime | Managed agent execution |
| ADK | Agent configuration and function calling |
| Gemini model | Intent interpretation and response generation |
| Python tool | Financial calculations and policy evaluation |
| Terraform | Deployment prerequisites and IAM |

## Business Capabilities

- Gross sales and net revenue calculation.
- Cost of goods sold.
- Gross profit and gross margin.
- Discount approval requirements.
- Commercial margin exception identification.
- Additional large-deal review requirements.

## Deterministic Business Logic

Financial calculations use Python Decimal
arithmetic.

Approval thresholds are implemented in code
rather than evaluated exclusively through
model reasoning.

The tool returns structured calculation results
and applicable approval requirements.

The model interprets user requests and
communicates the returned results.

## Policy Context

The tool uses a versioned snapshot of the
synthetic NRG commercial policy.

The current implementation does not dynamically
retrieve updated policies from the enterprise
document index.

Policy changes require maintenance of the
corresponding deterministic rules.

## Repository Structure

- commercial_calculator/agent.py: ADK agent.
- commercial_calculator/tools.py: Business logic.
- tests/test_tools.py: Deterministic unit tests.
- terraform/: Cloud deployment prerequisites.
- deploy.py: Agent Runtime deployment.
- requirements.txt: Python dependencies.
- .env.example: Environment configuration.

## Local development and deployment

Use the [CLI reference](../../CLI-REFERENCE.md#commercial-calculator) for dependency installation, local tests, and deployment. The [Terraform configuration](terraform/main.tf) provisions the enabled APIs, private staging bucket, runtime service account, and IAM bindings. The [deployment script](deploy.py) packages and deploys the agent and returns a Reasoning Engine resource name.

## Gemini Enterprise Registration

The intended registration mechanism is
native ADK registration using the Agent
Runtime resource name.

The employee-facing agent is exposed as:

NRG Commercial Calculator

This integration mechanism differs from the
direct A2A registration used for the BigQuery
Conversational Analytics data agent.

## Security

The agent uses a dedicated runtime service
account.

No service account keys are required.

The calculation tool does not access enterprise
documents, external APIs or transactional systems.

The agent does not authorize discounts,
contracts, expenditure or commercial exceptions.

Native Gemini Enterprise Model Armor integration
does not automatically protect registered
custom ADK agents.

Additional runtime-level screening and
authorization would be required according
to production risk requirements.

Only synthetic commercial information is used
in the current proof of concept.

## Cost Management

The runtime is configured with a minimum
instance count of zero and a maximum count
of one.

Potential costs include model consumption,
runtime execution, storage and managed sessions.

The Gemini Enterprise application trial does
not automatically cover external agent runtime
and model consumption.

## Architectural Decisions

- Use deterministic code for financial calculations.
- Separate model reasoning from business rules.
- Prefer managed runtime deployment over custom hosting.
- Use native ADK registration for employee access.
- Keep the implementation advisory and non-mutative.
- Avoid additional services without business justification.

## References

- https://google.github.io/adk-docs/
- https://docs.cloud.google.com/gemini-enterprise-agent-platform/build/runtime/quickstart-adk
- https://docs.cloud.google.com/gemini/enterprise/docs/register-and-manage-an-adk-agent
