# Enterprise Skills

These employee-facing Gemini Enterprise skills illustrate three package designs. Each skill supplies a method or output format. The connected enterprise data store supplies business facts such as contract terms, prices, and policies.

| Skill | Package | Example request |
|---|---|---|
| [Commercial Proposal Reviewer](commercial-proposal-planner/SKILL.md) | Standalone instructions for validating discounts, margins, and approvals | “Review this customer proposal and identify which approvals apply.” |
| [Supplier Risk Assessment](supplier-risk-assessment/SKILL.md) | Instructions, a Python calculation helper, and a calculation contract | “Recalculate NorthSupply’s supplier risk and summarize implications for renewal.” |
| [Executive Briefing Generator](executive-briefing-generator/SKILL.md) | Instructions, reporting guidelines, and an output template | “Prepare an executive briefing on supplier performance and decision points.” |

## Supplier risk calculation

The assistant retrieves source facts and passes scores, weights, and risk bands to the [Python helper](supplier-risk-assessment/scripts/calculate_risk.py) according to its [input contract](supplier-risk-assessment/references/calculation-contract.md). The script uses standard-library decimal arithmetic and needs no external API or credentials. Identical validated inputs yield the same result. Source retrieval and whether the platform actually invokes the script still need to be checked.

For example, scores of 80, 56, 75, 90, and 90 at weights of 25%, 25%, 20%, 15%, and 15% yield a weighted score of 76. With High starting at 60 and Moderate at 80, the result is High. The [Procurement Analyst’s risk specialist](../agents/procurement-analyst/subagents/supplier-risk-specialist.md) adapts the method and performs its own model-based calculation.

## Executive briefing package

The [reporting guidelines](executive-briefing-generator/references/reporting-guidelines.md) provide context for interpreting and presenting findings. The [briefing template](executive-briefing-generator/assets/executive-briefing-template.md) defines the output. This separation lets teams update the reporting format independently of the core instructions.

## Deployment and governance

Upload the populated Commercial Proposal Reviewer `SKILL.md` from the `commercial-proposal-planner` directory as a standalone file. Package the supplier risk and briefing skills individually using the [PowerShell commands](../CLI-REFERENCE.md#skill-packages) and upload the ZIPs in Gemini Enterprise.

See the [skill execution guide](../architecture/skill-execution.md) for package layout, invocation, version history, approved sharing, and review of executable skills. It also explains the distinction between employee-facing Skills and the developer Skill Registry.
