variable "nat_gateway_public_ip_prefix_associations" {
  description = <<EOT
Map of nat_gateway_public_ip_prefix_associations, attributes below
Required:
    - nat_gateway_id
    - public_ip_prefix_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    nat_gateway_id      = string
    public_ip_prefix_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.nat_gateway_public_ip_prefix_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.nat_gateway_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.nat_gateway_public_ip_prefix_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.public_ip_prefix_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

