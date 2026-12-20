variable "peerings" {
  description = "Virtual network peerings keyed by logical name."
  type = map(object({
    name                      = string
    resource_group_name       = string
    virtual_network_name      = string
    remote_virtual_network_id = string
  }))

  validation {
    condition = alltrue([
      for peering in values(var.peerings) :
      length(trimspace(peering.name)) > 0 &&
      length(trimspace(peering.resource_group_name)) > 0 &&
      length(trimspace(peering.virtual_network_name)) > 0 &&
      can(regex("^/subscriptions/[^/]+/resourcegroups/[^/]+/providers/microsoft\\.network/virtualnetworks/[^/]+$", lower(peering.remote_virtual_network_id)))
    ])
    error_message = "Every peering requires names and a complete remote VNet resource ID."
  }
}
