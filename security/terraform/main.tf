# --------------------------------------------------
# Model Armor API
# --------------------------------------------------

resource "google_project_service" "model_armor" {
  project = var.project_id
  service = "modelarmor.googleapis.com"

  disable_on_destroy = false
}

# --------------------------------------------------
# Input screening template
# --------------------------------------------------

resource "google_model_armor_template" "input" {
  project     = var.project_id
  location    = var.model_armor_location
  template_id = "nrg-input-screening"

  filter_config {

    pi_and_jailbreak_filter_settings {
      filter_enforcement = "ENABLED"
      confidence_level   = "MEDIUM_AND_ABOVE"
    }

    malicious_uri_filter_settings {
      filter_enforcement = "ENABLED"
    }

    sdp_settings {
      basic_config {
        filter_enforcement = "ENABLED"
      }
    }
  }

  depends_on = [
    google_project_service.model_armor
  ]
}

# --------------------------------------------------
# Output screening template
# --------------------------------------------------

resource "google_model_armor_template" "output" {
  project     = var.project_id
  location    = var.model_armor_location
  template_id = "nrg-output-screening"

  filter_config {

    pi_and_jailbreak_filter_settings {
      filter_enforcement = "DISABLED"
    }

    malicious_uri_filter_settings {
      filter_enforcement = "ENABLED"
    }

    sdp_settings {
      basic_config {
        filter_enforcement = "ENABLED"
      }
    }

    rai_settings {

      rai_filters {
        filter_type      = "HATE_SPEECH"
        confidence_level = "HIGH"
      }

      rai_filters {
        filter_type      = "HARASSMENT"
        confidence_level = "HIGH"
      }

      rai_filters {
        filter_type      = "DANGEROUS"
        confidence_level = "MEDIUM_AND_ABOVE"
      }

      rai_filters {
        filter_type      = "SEXUALLY_EXPLICIT"
        confidence_level = "MEDIUM_AND_ABOVE"
      }
    }
  }

  depends_on = [
    google_project_service.model_armor
  ]
}

# --------------------------------------------------
# Model Armor Data Access audit logging
# --------------------------------------------------

resource "google_project_iam_audit_config" "model_armor" {
  project = var.project_id
  service = "modelarmor.googleapis.com"

  audit_log_config {
    log_type = "DATA_READ"
  }

  depends_on = [
    google_project_service.model_armor
  ]
}