# Enterprise AI Workspace

An enterprise AI reference implementation for Nordic Retail Group (NRG), a fictional retailer and distributor operating across five European markets. The project shows how employees can find internal knowledge, analyze live business data, and follow governed workflows in Google Cloud Gemini Enterprise.

**Start with the presentation:** [Enterprise AI Workspace Technical Deep Dive (PDF)](presentation/enterprise-ai-workspace-technical-deep-dive.pdf)

## Solution at a glance

| Business use case | Implementation |
|---|---|
| Answer employee policy questions | Managed search over 24 synthetic PDFs ingested from Cloud Storage. One restricted finance document was excluded. |
| Review proposals and draft executive briefings | Reusable employee skills with instructions, executable helpers, references, or templates depending on the package. |
| Assess suppliers and prepare renewal recommendations | Departmental chat agents and a configured Workflow Builder process with structured outputs and conditional routing. |
| Analyze revenue, margins, and supplier performance | BigQuery Conversational Analytics with business definitions and verified SQL, exposed through direct A2A registration. |
| Calculate proposal profitability and approval requirements | A custom Python ADK agent on Agent Runtime invokes a deterministic calculation tool. |

The architecture starts with managed capabilities and adds custom code where repeatable business logic warrants it. Indexed documents and live analytics have separate authorization and execution paths. Recommendations and human review are explicit parts of the design. See the [enterprise reference architecture](architecture/enterprise-reference-architecture.md) for the system diagram and deployment patterns.

## Implementation scope

The proof of concept uses synthetic data and a privileged trial identity. Direct A2A integration was demonstrated independently of Agent Gateway. The native BigQuery federated connector was blocked by the enterprise identity prerequisite. Document ACL enforcement is a reference design. Model Armor screening is documented for supported native paths, with no inherited coverage for external agents. Production observability was excluded.

The [enterprise knowledge test set](evaluation/enterprise-knowledge-tests.csv) defines 20 cases with expected answers and source IDs. Results have yet to be recorded. Production readiness requires verification with distinct employee identities, realistic workloads, and explicit security and operational acceptance criteria.

## Start here

Read the [reference architecture](architecture/enterprise-reference-architecture.md) for the big picture. Then pick a capability below. If you’re rebuilding the demo, start with platform setup and the CLI reference.

| Guide | What it covers |
|---|---|
| [Platform setup](configuration/platform-setup.md) and [CLI reference](CLI-REFERENCE.md) | Environment prerequisites, command-line setup, tests, and deployment |
| [Managed RAG](architecture/managed-rag.md) and [synthetic corpus](enterprise-data/README.md) | Ingestion, grounding, and the source documents |
| [Agents](agents/README.md), [skills](skills/README.md), and [workflows](workflows/README.md) | Configuration, responsibilities, and source artifacts |
| [BigQuery integrations](integrations/README.md) | Infrastructure, semantic context, SQL, and interoperability |
| [Security and governance](security/README.md) | Implemented controls, trust boundaries, and production reference designs |
| [Business value](business-case/business-value.md) | Pilot use cases and measures of success |

Start with the platform setup and the implementation guide for the capability you want to reproduce. Terraform provisions supporting cloud resources. Native agents, skills, workflows, and application settings also require configuration in Gemini Enterprise.
