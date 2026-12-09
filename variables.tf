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
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

