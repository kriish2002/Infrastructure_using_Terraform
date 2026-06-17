peerings = {
  peering1 = {
    name                      = "private-net-to-virtual-net"
    resource_group_name       = "rg-check"
    virtual_network_name      = "private-net"
    remote_virtual_network_id = "/subscriptions/c8910526-ee3e-46ca-9040-847d816078b1/resourceGroups/rg-check/providers/Microsoft.Network/virtualNetworks/virtual-net"
  }

  peering2 = {
    name                      = "virtual-net-to-private-net"
    resource_group_name       = "rg-check"
    virtual_network_name      = "virtual-net"
    remote_virtual_network_id = "/subscriptions/c8910526-ee3e-46ca-9040-847d816078b1/resourceGroups/rg-check/providers/Microsoft.Network/virtualNetworks/private-net"
  }
}
