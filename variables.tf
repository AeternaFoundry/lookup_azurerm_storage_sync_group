variable "storage_sync_group_lookup" {
  description = <<EOT
Map of storage_sync_group_lookup, attributes below
Required:
    - name
    - storage_sync_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name            = string
    storage_sync_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_group_lookup : (
        can(regex("^[0-9a-zA-Z-_. ]*[0-9a-zA-Z-_]$", v.name))
      )
    ])
    error_message = "can only consist of letters, numbers, spaces, and any of the following characters: '.-_' and that does not end with characters: '. '"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

