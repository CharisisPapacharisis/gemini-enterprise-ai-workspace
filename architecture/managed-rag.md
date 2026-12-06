
# Managed Enterprise RAG Architecture

## Overview

Nordic Retail Group uses Gemini Enterprise to
provide enterprise search and grounded AI responses
over synthetic corporate documents.

Google manages document processing, indexing, retrieval, and answer
generation. The trial uses retrieval-augmented generation (RAG) to give
the assistant enterprise context it can cite. Reviewers can trace an
answer back to the source policy or business record.

## Document Ingestion Architecture

```mermaid
flowchart TD
    A["Local repository: Markdown and PDF"]
    B["Cloud Storage: general/ - 24 PDFs"]
    C["Cloud Storage: restricted/ - 1 PDF"]
    D["Gemini Enterprise Data Store"]
    E["Managed document processing"]
    F["Managed search index"]
    G["Nordic Retail AI Workspace"]
    H["Enterprise employee"]

    A --> B
    A --> C
    B -->|One-time ingestion| D
    D --> E
    E --> F
    F <--> G
    G <--> H

    C --- X["Outside the trial index"]

    style C fill:#fff3cd,stroke:#b8860b,color:#333
```

## Query-Time Architecture

```mermaid
sequenceDiagram
    participant U as Employee
    participant A as Gemini Enterprise App
    participant R as Managed Retrieval
    participant I as Search Index
    participant M as Gemini Model

    U->>A: Enterprise question
    A->>R: Retrieve relevant information
    R->>I: Search indexed content
    I-->>R: Relevant documents or chunks
    R-->>A: Retrieved enterprise context
    A->>M: Question and relevant context
    M-->>A: Grounded response
    A-->>U: Answer and source citations
```

## Architecture Characteristics

- Managed enterprise document ingestion.
- Native document parsing and indexing.
- Managed retrieval capabilities.
- Enterprise-grounded answer generation.
- Source attribution and citations.
- No custom RAG infrastructure.
- UI-based deployment and administration.

## Security Boundary

Cloud Storage is private and uses uniform
bucket-level IAM access.

Google documents that Cloud Storage permissions are not imported with
the documents during Gemini Enterprise ingestion. An employee who can
retrieve indexed content through Gemini Enterprise could therefore see
content from a document even if they cannot open the original Cloud
Storage object. [Google Cloud import guidance](https://docs.cloud.google.com/gemini/enterprise/docs/connectors/connect-cloud-storage)

A private source bucket protects the original objects. A production
RAG deployment also needs authorization on the indexed content, with
document-level controls where supported and configured.

The initial data store is intended for a
single-user synthetic proof of concept.

### Implementing document-level ACLs

1. Create a Gemini Enterprise data store with **This data store contains access control information** selected. Enable ACL enforcement at creation time.
2. Prepare import metadata for each Cloud Storage document. Use `acl_info` to specify which users or groups may read the document, using principals from the identity provider configured for Gemini Enterprise.
3. Import the documents with their ACL metadata and connect the access-controlled data store to the application. Test search and grounded answers with both an authorized identity and an identity excluded by the document ACL.

The current proof of concept excludes the restricted budget from ingestion. That exclusion tests ingestion scope only. A production ACL test would index a test document and verify that it appears only for authorized users. [Google Cloud access-control setup](https://docs.cloud.google.com/gemini/enterprise/docs/identity)

See the [data store configuration](../configuration/data-stores.md) for the recorded import settings.

## Enterprise search and notebooks

The Gemini Enterprise assistant searches connected company sources for questions such as “What is the hotel reimbursement limit in Sweden?” Gemini Notebook for business analyzes a curated collection, such as a set of supplier contracts. Enterprise search freshness depends on the connector and ingestion mode. Notebook analysis uses copies of uploaded or imported sources. [Google Cloud product comparison](https://docs.cloud.google.com/gemini/enterprise/docs/choose-product) · [Notebook source behavior](https://docs.cloud.google.com/gemini/enterprise/notebooklm-enterprise/docs/overview)

The proof of concept uses one-time ingestion for a static corpus. Re-import or refresh when source documents change. Scope full reconciliation carefully because it can remove indexed documents absent from the source set. For sources that change regularly, assess connector synchronization, including deletion and permission updates. For federated sources queried on demand, validate source authorization and latency.

## Testing grounded retrieval

Run the [knowledge test cases](../evaluation/enterprise-knowledge-tests.csv) in fresh Gemini Enterprise chats. Select the enterprise data store and turn off public web grounding where supported. Compare the response with the expected answer and open the citations to verify they support the claim. Record the actual answer, citations, and verdict in the CSV.

The Japan hotel reimbursement question checks how the assistant handles an undocumented policy. A question about the excluded budget checks the indexed corpus boundary. Testing user-specific authorization requires an indexed test document and identities with different permissions, as described above.

## Scope

This architecture represents a conceptual view
of the implemented managed service.

It does not describe Google's proprietary
internal implementation or exact service topology.
