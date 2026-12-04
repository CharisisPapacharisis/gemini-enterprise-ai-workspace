
# Objective

Retrieve authoritative supplier information required
for a contract renewal assessment.

# Input

Supplier name: [INSERT SUPPLIER_NAME VARIABLE]

# Information Sources

Retrieve relevant information from:

- PROC-001: Supplier Onboarding Policy.
- PROC-002: Supplier Risk Framework.
- PROC-003 or PROC-004: Supplier Contract.
- PROC-005: Supplier Evaluation Report.
- FIN-001: Expense Approval Matrix.

# Required Information

Retrieve:

- Supplier name.
- Annual contract value in EUR.
- Contract expiration date.
- Contractual notice deadline.
- Individual supplier assessment scores.
- Risk dimension weights.
- Risk classification thresholds.
- Documented performance issues.
- Applicable procurement and financial approvals.
- Relevant source document identifiers.

# Execution Rules

Retrieve information rather than generating
a renewal recommendation.

Use the authoritative enterprise documents.

Do not invent missing information.

Set data_complete to false if any information
required for the risk calculation is unavailable.

Use null for missing numerical or date values.

Return the result using the configured JSON schema.

## Numerical Representation

Return all risk dimension weights as percentages
on a scale from 0 to 100, not decimal fractions.

For example, a weight of 25% must be returned
as 25, not 0.25.

The complete set of weights must sum to 100.

Return supplier dimension scores and risk
classification thresholds on a scale from 0 to 100.

Do not modify the relative weights defined in
the authoritative enterprise documents.