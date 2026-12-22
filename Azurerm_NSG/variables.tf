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

  validation {
    condition = alltrue(flatten([
      for nsg in values(var.test_nsg) : [
        for rule in values(nsg.rule) :
        rule.priority >= 100 && rule.priority <= 4096 && rule.priority == floor(rule.priority)
      ]
    ]))
    error_message = "NSG rule priorities must be integers between 100 and 4096."
  }

  validation {
    condition = alltrue([
      for nsg in values(var.test_nsg) :
      length(distinct([
        for rule in values(nsg.rule) : "${lower(rule.direction)}:${rule.priority}"
      ])) == length(nsg.rule)
    ])
    error_message = "NSG rule priorities must be unique within each traffic direction."
  }
}
