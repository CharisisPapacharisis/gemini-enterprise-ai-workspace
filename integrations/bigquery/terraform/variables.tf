variable "project_id" {
  description = "Existing Enterprise AI Workspace GCP project ID."
  type        = string
}

variable "region" {
  description = "Location of the BigQuery dataset."
  type        = string
  default     = "europe-north1"
}

variable "dataset_id" {
  description = "Synthetic enterprise analytics dataset."
  type        = string
  default     = "nrg_analytics"
}

variable "analyst_member" {
  description = "IAM principal for federated BigQuery queries."
  type        = string
}