
# Enterprise Workflow Automation

The [Procurement Analyst](../agents/README.md#nrg-procurement-analyst) delegates work based on the conversation. The supplier renewal workflow puts input fields, validation, branches, and handoffs in the canvas. Workflow routing follows configured conditions. Gemini steps can still return different findings or make calculation errors.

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

## Structured handoffs

The retrieval node is authorized to search the enterprise store and passes its result through the [supplier information schema](supplier-renewal/schemas/supplier-information.json). The assessment node consumes that payload without a second search and returns [structured risk findings](supplier-renewal/schemas/risk-assessment.json). Conditions route incomplete assessments away from renewal recommendations and direct high or critical risk to remediation planning.

A valid JSON shape does not establish that the facts or score are correct. Verify the source values and assessment before making a renewal decision.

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
