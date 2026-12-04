variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
}

variable "model_armor_location" {
  description = "Model Armor multi-region"
  type        = string
  default     = "eu"

  validation {
    condition = contains(
      ["eu", "us"],
      var.model_armor_location
    )

    error_message = "Use eu or us for Gemini Enterprise integration."
  }
}