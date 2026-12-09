variable "automation_variables_lookup" {
  description = <<EOT
Map of automation_variables_lookup, attributes below
Required:
    - automation_account_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    automation_account_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

