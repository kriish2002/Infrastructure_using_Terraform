vnets = {
    vnet1 = {  
    name                = "virtual-net"
    location            = "east us"
    resource_group_name = "rg-check"
    address_space       = ["10.0.0.0/16"]
    }

    vnet2 = {  
    name                = "private-net"
    location            = "east us"
    resource_group_name = "rg-check"
    address_space       = ["10.1.0.0/16"]
    }
    }
 
