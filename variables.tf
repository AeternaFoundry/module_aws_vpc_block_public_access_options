variable "vpc_block_public_access_options" {
  description = <<EOT
Map of vpc_block_public_access_options, attributes below
Required:
    - internet_gateway_block_mode
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    internet_gateway_block_mode = string
    region                      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

