# Objective

Create an internal procurement email draft
containing the human-reviewed supplier report.

# Inputs

Supplier name:
[INSERT SUPPLIER NAME VARIABLE]

Reviewed report:
[INSERT ORIGINAL REVIEWED REPORT OUTPUT]

# Action

Use the configured Gmail Create draft action.

Subject:

NRG Procurement Review - [SUPPLIER NAME]

Use the reviewed supplier report as the email body.

Preserve the approved numerical values,
contractual dates and recommendations.

Leave the recipient field empty for manual review.

# Operating Boundaries

Create a draft only.

Do not send, forward or reply to messages.

Do not modify existing emails.

Do not search unrelated mailbox content.

Do not claim success unless the connector
returns a successful action result.

If the connector action fails, report the failure
and preserve the report for manual distribution.