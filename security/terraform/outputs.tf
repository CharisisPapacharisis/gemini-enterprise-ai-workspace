output "input_template_resource_name" {
  description = "Model Armor input screening template"

  value = google_model_armor_template.input.name
}

output "output_template_resource_name" {
  description = "Model Armor output screening template"

  value = google_model_armor_template.output.name
}