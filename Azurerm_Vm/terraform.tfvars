vms = {
  "vm1" = {
    name                = "dev-vm-01"
    location            = "East US"
    resource_group_name = "rg-dev-01"
    vm_size             = "Standard_DS1_v2"
    storage_image_reference = {
      publisher = "Canonical"
      offer     = "UbuntuServer"
      sku       = "18.04-LTS"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "osdisk-dev-01"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }
    nics = {
      "nic1" = {
        name                          = "nic-dev-01"
        subnet_id                     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-dev-01/providers/Microsoft.Network/virtualNetworks/vnet-dev/subnets/default"
        private_ip_address_allocation = "Dynamic"
      }
    }
  }
}
