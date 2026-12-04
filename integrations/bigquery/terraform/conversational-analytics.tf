resource "google_project_service" "analytics_services" {
  for_each = toset([
    "geminidataanalytics.googleapis.com",
    "cloudaicompanion.googleapis.com",
    "dataplex.googleapis.com",
    "agentregistry.googleapis.com"
  ])

  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}

resource "google_project_iam_member" "analytics_roles" {
  for_each = toset([
    "roles/geminidataanalytics.dataAgentCreator",
    "roles/geminidataanalytics.dataAgentUser",
    "roles/cloudaicompanion.user",
    "roles/bigquery.studioUser",
    "roles/datacatalog.viewer"
  ])

  project = var.project_id
  role    = each.value
  member  = var.analyst_member

  depends_on = [
    google_project_service.analytics_services
  ]
}