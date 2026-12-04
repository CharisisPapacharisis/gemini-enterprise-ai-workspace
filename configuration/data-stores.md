# Enterprise Data Stores and Connectors

Cloud Storage provided a controlled source for the first Gemini Enterprise integration. It let the project test ingestion and retrieval without depending on external subscriptions or third-party identity systems.

## Source and import configuration

| Setting | Recorded configuration |
|---|---|
| Storage location and class | `europe-north1`, Standard |
| Bucket access | Public access prevention and uniform bucket-level access enabled |
| Encryption | Google-managed keys |
| Recovery settings | Soft delete and object versioning disabled |
| Data store | NRG General Enterprise Knowledge |
| Data store location | Global |
| Source and format | Cloud Storage, unstructured PDFs under `general/` |
| Import mode | One-time ingestion |
| Parser and chunking | Digital parser, managed chunking enabled with the default size |
| Connected application | Nordic Retail AI Workspace |
| Document-level ACLs | Unconfigured in this trial |

The project records 24 imported PDFs out of 24 expected, with no reported errors. Markdown is the editable source format. Importing only PDFs avoided duplicate versions of the same content. The digital parser was suitable for the machine-readable trial PDFs. Scanned documents, complex layouts, and tables would need their own retrieval checks before adopting those settings for broader use.

## Corpus inventory

| Domain | Inventoried | Imported |
|---|---:|---:|
| Corporate | 3 | 3 |
| HR | 6 | 6 |
| Sales | 7 | 7 |
| Procurement | 5 | 5 |
| Finance | 2 | 1 |
| IT and security | 2 | 2 |
| Total | 25 | 24 |

The general documents used domain folders under `general/`. The [departmental budget](../enterprise-data/finance/departmental-budgets-2027.md) was placed under `restricted/finance/`, outside the import scope. This controls which records enter the index. Permission-aware retrieval requires separate identity and document access configuration and testing.

## Operating the index

For a document change, update the source export and run an appropriate refresh or re-import. Verify that search answers cite the current version and that deleted documents are no longer retrievable. Cloud Storage is billed separately from the Gemini Enterprise trial. See the [architecture](../architecture/managed-rag.md) and [Google Cloud connector guide](https://docs.cloud.google.com/gemini/enterprise/docs/connectors/connect-cloud-storage).

## BigQuery ingestion and federated queries

### Integration patterns

| Pattern | Request and data flow | NRG status and example |
|---|---|---|
| A. Search-based integration | Cloud Storage documents are ingested into a managed search index. Gemini retrieves relevant passages and uses them as evidence in its response. | Implemented. Look up a supplier contract's renewal notice period. |
| B. Federated analytical integration | Gemini uses the managed BigQuery MCP tools to inspect metadata and execute SQL in BigQuery under the user's credentials. Gemini uses the query results to answer the question. | Blocked in the trial by the enterprise identity prerequisite. Calculate quarterly spend by supplier from the source tables. |
| C. Domain-specific data agent | Gemini Enterprise provides access to a published BigQuery data agent configured with selected tables or views, business instructions, and verified SQL queries. | Implemented through direct A2A registration. Define how Procurement measures on-time delivery and pair a common question with reviewed SQL. |

Pattern C uses BigQuery Conversational Analytics to encode domain context for recurring questions. For example, Procurement can define which date counts as a delivery and provide a verified query for the on-time delivery rate. Pattern B offers direct analytical access to data the user is authorized to query. [BigQuery connector](https://docs.cloud.google.com/gemini/enterprise/docs/connectors/connect-bigquery) · [BigQuery Conversational Analytics](https://docs.cloud.google.com/bigquery/docs/conversational-analytics) · [Publish a BigQuery data agent](https://docs.cloud.google.com/bigquery/docs/create-data-agents#publish_a_data_agent_in_gemini_enterprise)

### BigQuery connector modes

Gemini Enterprise can ingest records from a BigQuery table into a managed search index or query BigQuery in place. Google recommends federation for analytical workloads. Federated mode uses Google's BigQuery MCP server and executes queries with the user's credentials. NRG can use this native connector for supported analytics without hosting a text-to-SQL service or its own MCP server. [Google Cloud BigQuery connector guide](https://docs.cloud.google.com/gemini/enterprise/docs/connectors/connect-bigquery)

| Dimension | Data ingestion | Federated query |
|---|---|---|
| Data access | Copy records from a selected table into a search index | Run queries in BigQuery |
| Storage | Additional managed copy of the imported data | Existing source tables, with no imported search copy of the table |
| Freshness | Reflects the last successful import or synchronization | Queries the source data in place |
| Main purpose | Search and retrieve individual records | Analyze structured data |
| Aggregations and joins | Search retrieves indexed records. Use SQL in BigQuery for joins and aggregates. | BigQuery executes SQL joins and aggregations |
| Source IAM permissions | BigQuery IAM is not copied into the data store | BigQuery evaluates the querying user's permissions |
| Row-level security | Source row policies are not replicated into the index | BigQuery enforces source row policies during execution |
| Cost drivers | BigQuery import costs, Gemini Enterprise indexing and storage, and applicable transfer charges | BigQuery compute charged to the query's billing project |

For example, use ingestion to find an individual supplier catalog record by name. Use federation to total quarterly spend by supplier or join purchase orders to delivery records. The [integrations guide](../integrations/README.md) records the BigQuery implementation and the federation constraint.
