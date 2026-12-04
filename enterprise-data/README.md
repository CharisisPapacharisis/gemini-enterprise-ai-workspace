
# Nordic Retail Group — Synthetic Enterprise Knowledge

## Company Overview

Nordic Retail Group (NRG) is a fictional multinational
retail and distribution company headquartered in
Stockholm, Sweden.

The company was founded in 2008 and operates across
Sweden, Norway, Denmark, Finland, and Germany.

NRG employs approximately 2,000 people and generates
annual revenue of approximately EUR 420 million.

Its business model combines B2B distribution,
physical retail, and e-commerce.

## Product Categories

- Consumer electronics
- Home appliances
- Lifestyle products

## Organizational Structure

| Department | Employees |
|---|---:|
| Executive Management | 20 |
| Sales and Commercial | 180 |
| Retail Operations | 1200 |
| Procurement and Supply Chain | 300 |
| Finance and Legal | 100 |
| Human Resources | 70 |
| IT, Data and Security | 130 |
| Total | 2000 |

## Enterprise AI Initiative

NRG is introducing Gemini Enterprise to improve
employee productivity, enterprise knowledge discovery,
and business process automation.

The initial proof of concept focuses on:

- HR employee support
- Sales account intelligence
- Procurement risk assessment
- Enterprise knowledge discovery
- AI governance and controlled adoption

## Enterprise Technology Landscape

| System | POC Implementation |
|---|---|
| Cloud Storage | Implemented as the source for one-time PDF ingestion |
| Google Drive | Planned, subject to availability |
| BigQuery | Planned, subject to availability |
| Salesforce | Simulated customer documentation |
| SAP ERP | Simulated procurement and financial data |
| ServiceNow | Conceptual integration only |

## Knowledge Design Principles

- All business information is synthetic.
- Documents share consistent business rules.
- Related documents support cross-document reasoning.
- Documents contain realistic numerical information.
- Documents have defined owners and classifications.
- No real personal or customer information is used.

## Using the corpus

The [business rules](business-rules.md) describe the relationships across
the synthetic records. Use the [enterprise knowledge test set](../evaluation/enterprise-knowledge-tests.csv)
to compare assistant answers and citations with the underlying documents.
The [data store inventory](../configuration/data-stores.md) explains why
one of the 25 business documents was held outside the trial index.

## Disclaimer

Nordic Retail Group is a fictional organization.

All company information, policies, financial figures,
customer records, and supplier contracts are created
exclusively for educational and demonstration purposes.
