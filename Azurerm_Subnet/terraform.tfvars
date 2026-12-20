subnets = {
  subnet1 = {
    name                 = "test-subnet"
    resource_group_name  = "rg-check"
    virtual_network_name = "virtual-net"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "prod-subnet"
    resource_group_name  = "rg-check"
    virtual_network_name = "virtual-net"
    address_prefixes     = ["10.0.2.0/24"]
  }
}
