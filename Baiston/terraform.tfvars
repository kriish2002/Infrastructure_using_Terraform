# Variable values for Azure Bastion
bastions = {
    bastion1 = {
        name = "baiston-test"
        location = "east us"
        resource_group_name = "rg-check"

        azure_public_ip = ["10.0.0.0/16"]
         allocation_method   = "Static"

        subnet_id = "/subscriptions/c8910526-ee3e-46ca-9040-847d816078b1/resourceGroups/rg-check/providers/Microsoft.Network/virtualNetworks/virtual-net"
    }
}

bastion_subnets = {
    bastion1 = {
  name                 = "AzureBastionSubnet"
  resource_group_name  = "rg-check"
  location             = "east us"
  virtual_network_name = "virtual-net"
  address_prefixes     = ["10.0.1.0/26"]
  }

}  
