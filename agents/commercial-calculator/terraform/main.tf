terraform {
  required_version = ">= 1.6.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.7"
    }
  }
}

variable "project_id" {
  type        = string
  description = "Existing Enterprise AI Workspace project ID"
}

variable "location" {
  type    = string
  default = "us-central1"
}

variable "deployer_member" {
  type        = string
  description = "Authenticated developer principal, including user: prefix"
}

provider "google" {
  project = var.project_id
}

resource "google_project_service" "agent_platform" {
  project = var.project_id
  service = "aiplatform.googleapis.com"

  disable_on_destroy = false
}

resource "google_project_service" "resource_manager" {
  project = var.project_id
  service = "cloudresourcemanager.googleapis.com"

  disable_on_destroy = false
}

resource "google_storage_bucket" "agent_staging" {
  project  = var.project_id
  name     = "${var.project_id}-adk-staging"
  location = var.location

  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false

  soft_delete_policy {
    retention_duration_seconds = 0
  }
}

resource "google_service_account" "agent_runtime" {
  project      = var.project_id
  account_id   = "nrg-commercial-agent"
  display_name = "NRG Commercial Calculator Runtime"
}

resource "google_project_iam_member" "model_access" {
  project = var.project_id
  role    = "roles/aiplatform.user"
  member  = "serviceAccount:${google_service_account.agent_runtime.email}"
}

resource "google_service_account_iam_member" "deployer" {
  service_account_id = google_service_account.agent_runtime.name
  role               = "roles/iam.serviceAccountUser"
  member             = var.deployer_member
}

output "staging_bucket" {
  value = "gs://${google_storage_bucket.agent_staging.name}"
}

output "runtime_service_account" {
  value = google_service_account.agent_runtime.email
}

output "location" {
  value = var.location
}
