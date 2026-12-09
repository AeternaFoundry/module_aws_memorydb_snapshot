variable "memorydb_snapshots" {
  description = <<EOT
Map of memorydb_snapshots, attributes below
Required:
    - cluster_name
Optional:
    - kms_key_arn
    - name
    - name_prefix
    - region
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    cluster_name = string
    kms_key_arn  = optional(string)
    name         = optional(string)
    name_prefix  = optional(string)
    region       = optional(string)
    tags         = optional(map(string))
    tags_all     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

