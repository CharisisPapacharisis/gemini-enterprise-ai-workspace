
resource "google_project_service" "bigquery" {
  project            = var.project_id
  service            = "bigquery.googleapis.com"
  disable_on_destroy = false
}

resource "google_bigquery_dataset" "analytics" {
  project                    = var.project_id
  dataset_id                 = var.dataset_id
  friendly_name              = "NRG Enterprise Analytics"
  description                = "Synthetic sales and procurement data for Gemini Enterprise."
  location                   = var.region
  delete_contents_on_destroy = false

  labels = {
    environment = "dev"
    project     = "enterprise-ai-workspace"
    data_type   = "synthetic"
  }

  depends_on = [
    google_project_service.bigquery
  ]
}

locals {
  tables = {
    customers = {
      description = "NRG business customer master data."

      fields = [
        {
          name        = "customer_id"
          type        = "STRING"
          description = "Unique NRG customer identifier."
        },
        {
          name        = "customer_name"
          type        = "STRING"
          description = "Customer organization name."
        },
        {
          name        = "country"
          type        = "STRING"
          description = "Customer primary market."
        }
      ]
    }

    products = {
      description = "NRG product catalog and reference prices in EUR."

      fields = [
        {
          name        = "product_id"
          type        = "STRING"
          description = "Unique NRG product identifier."
        },
        {
          name        = "product_name"
          type        = "STRING"
          description = "Commercial product name."
        },
        {
          name        = "category"
          type        = "STRING"
          description = "Product category."
        },
        {
          name        = "list_price_eur"
          type        = "NUMERIC"
          description = "Current reference unit price in EUR excluding tax."
        }
      ]
    }

    sales_transactions = {
      description = "Synthetic B2B sales transaction lines for analytical reporting."

      fields = [
        {
          name        = "transaction_id"
          type        = "STRING"
          description = "Unique sales transaction line identifier."
        },
        {
          name        = "transaction_date"
          type        = "DATE"
          description = "Date of the sales transaction."
        },
        {
          name        = "customer_id"
          type        = "STRING"
          description = "Reference to customers.customer_id."
        },
        {
          name        = "product_id"
          type        = "STRING"
          description = "Reference to products.product_id."
        },
        {
          name        = "quantity"
          type        = "INTEGER"
          description = "Number of product units sold."
        },
        {
          name        = "unit_price_eur"
          type        = "NUMERIC"
          description = "Unit price before discount, in EUR excluding tax."
        },
        {
          name        = "discount_pct"
          type        = "NUMERIC"
          description = "Discount on a 0-100 scale. For example, 25 means 25 percent."
        },
        {
          name        = "unit_cost_eur"
          type        = "NUMERIC"
          description = "Cost of goods sold per unit in EUR."
        }
      ]
    }

    supplier_performance = {
      description = "Monthly supplier delivery and quality metrics."

      fields = [
        {
          name        = "supplier_id"
          type        = "STRING"
          description = "Unique supplier identifier."
        },
        {
          name        = "supplier_name"
          type        = "STRING"
          description = "Supplier organization name."
        },
        {
          name        = "reporting_month"
          type        = "DATE"
          description = "First calendar day of the reporting month."
        },
        {
          name        = "orders_delivered"
          type        = "INTEGER"
          description = "Total orders delivered during the month."
        },
        {
          name        = "orders_on_time"
          type        = "INTEGER"
          description = "Orders delivered within the agreed delivery window."
        },
        {
          name        = "defective_units"
          type        = "INTEGER"
          description = "Number of defective units received."
        },
        {
          name        = "units_received"
          type        = "INTEGER"
          description = "Total product units received."
        }
      ]
    }
  }
}

resource "google_bigquery_table" "tables" {
  for_each = local.tables

  project             = var.project_id
  dataset_id          = google_bigquery_dataset.analytics.dataset_id
  table_id            = each.key
  description         = each.value.description
  deletion_protection = true

  schema = jsonencode([
    for field in each.value.fields : merge(
      field,
      {
        mode = "REQUIRED"
      }
    )
  ])

  labels = {
    data_type = "synthetic"
  }
}

resource "google_project_iam_member" "query_user" {
  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = var.analyst_member

  depends_on = [
    google_project_service.bigquery
  ]
}

resource "google_bigquery_dataset_iam_member" "data_reader" {
  project    = var.project_id
  dataset_id = google_bigquery_dataset.analytics.dataset_id
  role       = "roles/bigquery.dataViewer"
  member     = var.analyst_member
}
