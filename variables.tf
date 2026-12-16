variable "virtual_desktop_workspace_application_group_associations" {
  description = <<EOT
Map of virtual_desktop_workspace_application_group_associations, attributes below
Required:
    - application_group_id
    - workspace_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    application_group_id = string
    workspace_id         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_workspace_application_group_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_workspace_application_group_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.application_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

