test_nsg = {
  web-nsg = {
    network_security_group_name   = "check-nsg"
    location                      = "east us"
    resource_group_name           = "rg-check"

    rule = {
      http = {
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}