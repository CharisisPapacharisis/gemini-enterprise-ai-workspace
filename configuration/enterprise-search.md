# Enterprise Search and Grounding

Nordic Retail Group uses Gemini Enterprise to help employees discover and reason over internal information. For example, an employee can ask about hotel reimbursement without knowing which HR document contains the rule. A reviewer can then compare the answer and its citations with the source policy.

## Product positioning

Gemini Enterprise and Gemini Notebook for business serve complementary use cases. This proof of concept uses Gemini Enterprise as the company search surface. A procurement team could use a notebook to analyze a deliberately selected set of contracts and supplier reports for a specific review.

| Capability | Gemini Enterprise | Gemini Notebook for business |
|---|---|---|
| Knowledge scope | Connected enterprise sources | Curated sources within a notebook |
| Primary objective | Enterprise assistance and automation | Focused research and knowledge analysis |
| Data integration | Managed connectors and data stores | Upload or import sources into a notebook |
| Data freshness | Depends on the connector and ingestion mode | Analysis uses copies created when sources are uploaded or imported |
| Custom agents and workflows | Supported through platform capabilities | Focused on source analysis and synthesis |
| Typical use | Organization-wide AI workspace | Departmental or project research |

Google documents the [product positioning](https://docs.cloud.google.com/gemini/enterprise/docs/choose-product) and [notebook source behavior](https://docs.cloud.google.com/gemini/enterprise/notebooklm-enterprise/docs/overview).

## How search was configured

The employee-facing application queries a connected managed data store populated from Cloud Storage. The source repository, searchable index, and application each have their own configuration and lifecycle. See the [architecture](../architecture/managed-rag.md) and [data store configuration](data-stores.md).

Enterprise grounding uses company sources. Public web grounding uses Google Search and was exercised in the initial smoke tests. For enterprise retrieval checks, select the connected store, disable public web grounding where supported, and start each case in a fresh conversation. Review the answer against the policy or business record and check whether each citation supports the claim.

## Choosing an integration pattern

| Pattern | When it fits | What to verify |
|---|---|---|
| One-time ingestion | A static corpus or controlled trial | How to re-import a revised file and remove superseded content |
| Periodic synchronization | Sources that change regularly | Sync cadence, deletion handling, and permission updates |
| Federated retrieval | Supported sources queried at request time | Source authentication, access enforcement, and latency |

The trial used one-time ingestion. An update to the Cloud Storage object requires an index refresh or import before reviewers can assume that answers reflect the change. Scope any full reconciliation carefully because reconciliation can remove records absent from the source set.

## Reviewing retrieval behavior

Use the [evaluation cases](../evaluation/enterprise-knowledge-tests.csv) to check direct answers, cross-document reasoning, and unknown or excluded information. A question about Japan hotel reimbursement tests whether the assistant avoids inventing a rule. The excluded budget tests the boundary of the indexed corpus. A separate multi-user test would be needed to establish whether two users with different permissions see the appropriate results.
