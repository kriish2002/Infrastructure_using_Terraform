variable "test_nsg" {
  description = "Network security groups keyed by logical name."
  type = map(object({
    network_security_group_name = string
    location                    = string
    resource_group_name         = string
    rule = optional(map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), {})
  }))
}
