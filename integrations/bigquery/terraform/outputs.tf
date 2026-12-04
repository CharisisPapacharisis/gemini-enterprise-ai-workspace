output "dataset_id" {
  description = "Fully qualified BigQuery dataset."
  value = join(".", [
    var.project_id,
    google_bigquery_dataset.analytics.dataset_id
  ])
}

output "table_ids" {
  description = "Provisioned BigQuery tables."

  value = [
    for table in google_bigquery_table.tables :
    table.table_id
  ]
}

output "location" {
  value = google_bigquery_dataset.analytics.location
}