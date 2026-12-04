
# Objective

Calculate and classify supplier risk using the
structured information provided by the previous
workflow step.

# Input

[INSERT RETRIEVE SUPPLIER INFORMATION OUTPUT]

# Validation

Before calculating:

- Verify that data_complete is true.
- Verify that all five dimension scores are present.
- Verify that all scores are between 0 and 100.
- Verify that all weights are present and nonnegative.
- Verify that the weights sum to 100.
- Verify that risk thresholds are correctly ordered.

If any validation requirement fails:

- Set assessment_valid to false.
- Set risk_classification to UNKNOWN.
- Set weighted_score to null.
- Explain the missing or invalid information.

Do not continue with a partial risk calculation.

# Calculation

For each dimension calculate:

Contribution = score multiplied by weight divided by 100.

Sum the contributions to obtain the weighted score.

Apply the risk thresholds supplied in the input.

Classify the supplier as:

- LOW
- MODERATE
- HIGH
- CRITICAL

# Output

Return the weighted score, risk classification,
assessment validity, calculation summary and
any identified validation issues.

Do not retrieve additional information or
invent missing values.

Do not generate a renewal decision.

Use the configured JSON output schema.
