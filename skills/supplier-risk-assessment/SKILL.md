---
name: supplier-risk-assessment
description: >
  Assess Nordic Retail Group suppliers, calculate weighted supplier risk scores,
  classify risk and evaluate renewal requirements. Use for supplier reviews,
  procurement risk assessments and contract renewal recommendations.
metadata:
  author: Nordic Retail Group
  version: "1.0"
---
# Supplier Risk Assessment

Retrieve the supplier metrics, weights and risk bands from connected enterprise sources, prioritizing PROC-002 and PROC-005. For renewal advice also retrieve PROC-001, the relevant supplier contract, FIN-001 and SEC-001. Do not invent missing inputs.

Read `references/calculation-contract.md`. Construct the JSON input using the retrieved values. Execute `scripts/calculate_risk.py` with the JSON as its single command-line argument. Use the actual returned JSON for the numerical result; do not silently substitute mental arithmetic. If script execution is unavailable, state that deterministic execution could not be verified and distinguish any manual estimate.

Report the five component scores, weights, contributions, total score and risk classification. Compare the calculated score with the supplier report. Identify discrepancies without hiding them. For renewals, identify contractual deadlines, financial approvals, risk assessment and remediation requirements using the cited policies. Treat all recommendations as advisory; never approve or renew contracts or perform external writes.

Output: executive assessment; scoring table; contract and policy implications; recommended next steps; sources; calculation execution status. Cite the enterprise sources for inputs and distinguish retrieved facts from calculated outputs.
