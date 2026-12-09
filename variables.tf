variable "spring_cloud_application_insights_application_performance_monitorings" {
  description = <<EOT
Map of spring_cloud_application_insights_application_performance_monitorings, attributes below
Required:
    - name
    - spring_cloud_service_id
Optional:
    - connection_string
    - globally_enabled
    - role_instance
    - role_name
    - sampling_percentage
    - sampling_requests_per_second
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                         = string
    spring_cloud_service_id      = string
    connection_string            = optional(string)
    globally_enabled             = optional(bool)
    role_instance                = optional(string)
    role_name                    = optional(string)
    sampling_percentage          = optional(number)
    sampling_requests_per_second = optional(number)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_application_insights_application_performance_monitorings : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_application_insights_application_performance_monitorings : (
        v.sampling_requests_per_second == null || (v.sampling_requests_per_second >= 0)
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_application_insights_application_performance_monitorings : (
        v.sampling_percentage == null || (v.sampling_percentage >= 0 && v.sampling_percentage <= 100)
      )
    ])
    error_message = "must be between 0 and 100"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

