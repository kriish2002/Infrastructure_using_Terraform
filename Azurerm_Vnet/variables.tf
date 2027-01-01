variable "vnets" {
  description = "Virtual networks keyed by logical name."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))

  validation {
    condition = alltrue([
      for vnet in values(var.vnets) : length(vnet.address_space) > 0 && alltrue([
        for cidr in vnet.address_space : can(cidrhost(cidr, 0))
      ])
    ])
    error_message = "Each VNet must have at least one valid CIDR address range."
  }
  validation {
    condition = length(distinct([
      for vnet in values(var.vnets) : jsonencode([
        lower(trimspace(vnet.resource_group_name)),
        lower(trimspace(vnet.name))
      ])
    ])) == length(var.vnets)
    error_message = "Virtual network names must be unique within each resource group."
  }
}
