
# Enterprise Security and Governance

## Overview

The Nordic Retail Group solution uses managed
Gemini Enterprise security and governance controls
to protect enterprise information, manage agent
distribution, and govern AI-powered business processes.

The architecture distinguishes identity, authorization,
data protection, agent governance, AI interaction
screening, and operational monitoring.

## Security Architecture

```mermaid
flowchart TD
    U[Enterprise Employee] --> I[Identity Provider]
    I --> A[Application Authorization]
    A --> G[Gemini Enterprise]
    G -->|Covered native interactions| M[Native AI Interaction Screening]

    G --> AG[Agent and Skill Governance]
    AG --> W[Workflow Execution]
    W --> H[Human Approval]

    AG --> R[Enterprise Document Retrieval]
    R -.-> ACL["Document ACLs (production reference)"]

    G --> E[Registered External Agents]
    E --> B[Source-System Authorization]
    B --> BQ[BigQuery]

    L["Audit Logging and Monitoring (production reference)"] -.-> G
    L -.-> B
```

This diagram represents the target security
architecture rather than universal coverage
of all implemented controls.

External registered agents have separate
security and screening requirements.

## Implementation Status

| Security Control | Status |
|---|---|
| Cloud Storage public access prevention | Configured |
| Uniform bucket-level access | Configured |
| Restricted document exclusion | Implemented |
| Shared enterprise data store | Implemented |
| Enterprise identity configuration | Blocked by organization prerequisite |
| Document-level ACL enforcement | Reference architecture only |
| Granular application and data store IAM | Explored |
| BigQuery analytical IAM | Terraform-managed |
| Separate employee authorization testing | Not performed |
| Agent sharing governance | Configured |
| Skill sharing governance | Configured |
| Administrative skill suspension | Demonstration |
| Native workflow human approval | Documented in security configuration. Reconcile with the workflow manifest before reproducing. |
| Native Model Armor integration | Configured for supported paths according to the security manifest |
| Enterprise observability and audit-log validation | Outside proof-of-concept scope |

## Identity and Authentication

Gemini Enterprise supports enterprise identity
integration through Google Identity and Workforce
Identity Federation.

The current implementation uses a personal
Google account in a development environment.

Configuring enterprise Google Identity returned
an error because the GCP project was not associated
with a Cloud Identity customer ID.

Enterprise identity and group-based authorization
are therefore documented as production requirements
rather than fully deployed capabilities.

## Authorization Layers

The architecture distinguishes:

- Google Cloud project IAM.
- Gemini Enterprise application authorization.
- Individual data store authorization.
- Document-level access controls.
- Agent and skill distribution permissions.
- Source-system authorization.
- Downstream action permissions.

Natural-language instructions do not replace
enforced authorization mechanisms.

## Cloud Storage Security

The enterprise document bucket uses uniform
bucket-level access and public access prevention.

Source document authorization is managed
through Cloud Storage IAM.

Cloud Storage permissions are not automatically
preserved when document content is ingested
into Gemini Enterprise.

The indexed content requires its own access
control architecture.

## Indexed Document Authorization

The implemented enterprise knowledge store
contains 24 synthetic documents.

Document-level ACL enforcement is not enabled.

The restricted departmental budget document
was deliberately excluded from ingestion.

This demonstrates data minimization rather
than identity-dependent document authorization.

Document classification metadata does not
independently enforce access permissions.

## Document ACL Reference Architecture

Production access-controlled ingestion requires:

1. Compatible enterprise identity configuration.
2. An ACL-enabled data store.
3. Document metadata containing authorized principals.
4. Mapping of user identities and groups.
5. Validation using separately authorized users.

The repository includes representative JSONL
metadata for an ACL-enabled ingestion design.

See [Document ACL Metadata](examples/document-acl-metadata.jsonl).

The example is not deployed.

The bucket paths and group identities are
illustrative placeholders.

## BigQuery Authorization

The analytical implementation uses:

- Project-level BigQuery Job User permissions.
- Dataset-level BigQuery Data Viewer permissions.
- Conversational Analytics agent access permissions.
- Authenticated analytical execution.

BigQuery authorization remains distinct from
Gemini Enterprise application and agent access.

The data agent is configured with selected
analytical knowledge sources.

Conversational Analytics provides managed
read-only analytical capabilities.

Production deployments may additionally use:

- Row-level access policies.
- Column-level access controls.
- Authorized views.
- Dynamic data masking.

The current development identity has existing
administrative privileges.

Least-privilege enforcement for distinct
employee identities has not been demonstrated.

## Agent Governance

Native agents and registered external agents
are managed through Gemini Enterprise.

The intended governance configuration enables
employee-created agents while requiring
administrative approval for organizational sharing.

Agent distribution permissions do not replace
source-system authorization.

Agent instructions provide behavioral guidance
but do not independently enforce access controls.

## Skill Governance

Custom skills are enabled to support reusable
enterprise capabilities.

Administrative approval is required for sharing
skills with other employees.

Administrators can temporarily suspend skills.

Executable skill packages require review of
natural-language instructions, scripts, dependencies,
and information-handling behavior.

## Workflow Governance

The Supplier Renewal Workflow demonstrates
native human-in-the-loop approval.

Workflow execution is paused for report review.

Rejected reports do not proceed to finalization.

Approval of an analytical report does not
authorize a supplier contract or expenditure.

Formal business authorization remains governed
by the appropriate organizational policies
and downstream business systems.

## External Agent Security

The BigQuery data agent is registered through
direct A2A integration.

External agent execution introduces separate
authentication, authorization, and monitoring
responsibilities.

Native Gemini Enterprise Model Armor coverage
does not extend universally to registered
custom A2A or ADK agents.

External agent security must be addressed
through appropriate controls at the agent
runtime, integration, or source-system layer.

## Screening enforcement and failure modes

| Decision | When it applies | Options |
|---|---|---|
| Enforcement mode | Screening completes and detects a violation. | **Inspect only** observes the violation and allows the interaction to proceed. **Inspect and block** stops the interaction when the configured policy requires it. |
| Failure mode | Screening is unavailable or cannot complete. | **Fail-open** allows a potentially unscreened interaction to preserve availability. **Fail-closed** blocks the interaction until screening is available. |

NRG selects **fail-closed** as its design policy for covered interactions. If a screening service is unavailable when an employee submits a request, the request stops until it can be screened. This prioritizes screening coverage at the cost of availability during an outage. Enforcement mode remains a separate decision about what happens when screening succeeds and flags a violation.

## Additional data protection capabilities

| Capability | Purpose | NRG decision |
|---|---|---|
| Google-managed encryption | Default encryption at rest | Retain. |
| Customer-managed encryption keys (CMEK) | Give the customer control over encryption keys through Cloud KMS | Outside the proof of concept deployment. |
| VPC Service Controls | Restrict access to supported services and data movement across service perimeters | Outside the proof of concept deployment. |
| Data residency | Select supported storage and processing locations for the services in scope | Evaluate during architecture design. |
| Security Command Center | Centralize security posture management and findings | Outside the proof of concept deployment. |
| Sensitive Data Protection | Detect sensitive information | Use through Model Armor for covered interactions. |

Decide on CMEK and data residency before creating the Gemini Enterprise application and data stores. Google documents CMEK support for US or EU multi-region apps and data stores. Global resources are ineligible. Configure the key before creating resources that need CMEK, and verify storage and processing commitments for the features and connectors in scope. [Google Cloud CMEK guidance](https://docs.cloud.google.com/gemini/enterprise/docs/cmek)


## Native Model Armor Integration

The solution integrates Model Armor directly
with Gemini Enterprise through native
application-level configuration.

No custom security middleware or screening
backend is deployed.

Two separate screening templates are maintained
through Terraform.

### Screening Architecture

```mermaid
flowchart TD
    U[Employee Prompt] --> I[Input Screening]

    I --> D{Policy Violation}

    D -->|Detected| X[Block Interaction]
    D -->|Screening unavailable| X
    D -->|Not Detected| G[Gemini Enterprise]

    G --> R[Response Screening]

    R --> V{Policy Violation}

    V -->|Detected| X
    V -->|Screening unavailable| X
    V -->|Not Detected| O[Employee Response]

    T1[Input Template] --> I
    T2[Output Template] --> R
```

### Screening Templates

| Filter | Input | Output |
|---|---|---|
| Prompt injection and jailbreak | Medium and above | Disabled |
| Sensitive Data Protection | Enabled | Enabled |
| Malicious URI detection | Enabled | Enabled |
| Responsible AI filters | Native Gemini protection | Explicit thresholds |

Input and output screening have different
security objectives.

Input screening focuses on malicious instructions
and sensitive information entering the assistant.

Output screening focuses on sensitive information,
harmful content, and malicious URLs in responses.

### Configured screening policy

The security manifest records **Inspect and Block** and **Fail Closed**. See [Screening enforcement and failure modes](#screening-enforcement-and-failure-modes) for the separate decisions. Runtime behavior during a screening outage has no recorded validation.

### Sensitive Data Handling

The native integration blocks content that
matches configured Sensitive Data Protection
detectors.

It does not automatically return masked or
de-identified content to the assistant.

Model Armor does not replace source-system
authorization or document-level ACL enforcement.

### Regional Configuration

Model Armor templates use the EU multi-region.

The Gemini Enterprise application uses the
Global location.

Model Armor template residency does not establish
an EU-only processing boundary for the entire
enterprise application.

### Coverage Boundary

Native Model Armor screening applies to
supported Gemini Enterprise interactions.

Registered custom A2A and ADK agents are not
covered by this native screening integration.

The registered BigQuery Data Agent therefore
has a separate security boundary.

External agent runtimes must implement suitable
security controls according to their risk profile.

### Infrastructure Resources

- [Model Armor Terraform](terraform/)
- [Security Configuration](configuration.yaml)

## Enterprise Observability

Gemini Enterprise provides native operational
observability through Cloud Logging, Cloud Trace
and Cloud Monitoring.

Observability can be configured at the Core
Assistant level and individually for supported
agents.

External agents require appropriate monitoring
within their own execution environments.

Production deployments should establish audit
logging, distributed tracing, operational metrics,
log access controls and sensitive data retention
policies.

Detailed observability configuration and validation
are outside the scope of this POC.


## Architectural Decisions

### AD-SEC01: Defense in depth

Separate authentication, authorization,
AI interaction screening, and monitoring.

No individual control provides complete
enterprise AI security.

### AD-SEC02: Data minimization

Exclude unnecessary restricted information
from the shared enterprise search index.

### AD-SEC03: Explicit indexed data authorization

Do not assume source Cloud Storage permissions
are automatically inherited by ingested content.

### AD-SEC04: Source-system authorization

Preserve applicable BigQuery authorization
during analytical execution.

### AD-SEC05: Governed employee extensibility

Enable agent and skill development while
maintaining controlled organizational distribution.

### AD-SEC06: Execution-level approval

Use native human approval mechanisms for
business processes requiring human review.

### AD-SEC07: External agent trust boundaries

Treat independently managed agents as
separate security and operational boundaries.

### AD-SEC08: Honest authorization validation

Distinguish configured permissions from
independently verified least-privilege enforcement.


### AD-SEC09: Native security integration

Prefer native Model Armor integration for
supported Gemini Enterprise interactions
rather than custom screening middleware.

### AD-SEC10: Separate screening policies

Maintain independent input and output screening
templates to reflect different security risks.

### AD-SEC11: Fail-closed enforcement

Block covered interactions when required
security screening cannot be performed.

### AD-SEC12: Privacy-conscious observability

Collect operational telemetry while minimizing
unnecessary retention of sensitive conversational
content.

### AD-SEC13: Managed instrumentation

Use native Gemini Enterprise instrumentation
for supported application and agent monitoring.

### AD-SEC14: Explicit security coverage

Distinguish native application security
from independently managed external agent
security responsibilities.


## References

- https://docs.cloud.google.com/gemini/enterprise/docs/security-overview
- https://docs.cloud.google.com/gemini/enterprise/docs/identity
- https://docs.cloud.google.com/gemini/enterprise/docs/iam-policy-for-apps-and-data-stores
- https://docs.cloud.google.com/gemini/enterprise/docs/manage-skills
- https://docs.cloud.google.com/gemini/enterprise/docs/share-custom-agents
- https://docs.cloud.google.com/gemini/enterprise/docs/enable-model-armor
- https://docs.cloud.google.com/bigquery/docs/access-control
