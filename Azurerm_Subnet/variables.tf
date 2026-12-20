variable "subnets" {
  description = "Subnets keyed by logical name."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))

  validation {
    condition = alltrue([
      for subnet in values(var.subnets) : length(subnet.address_prefixes) > 0 && alltrue([
        for cidr in subnet.address_prefixes : can(cidrhost(cidr, 0))
      ])
    ])
    error_message = "Each subnet must have at least one valid CIDR address prefix."
  }
}
