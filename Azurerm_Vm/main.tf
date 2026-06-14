


resource "azurerm_network_interface" "testnet" {
  for_each = var.nics

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.name
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}




# resource "azurerm_virtual_machine" "main" {
#   for_each = var.vms

#   name                = each.value.name
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name
#   vm_size             = each.value.vm_size

#   # Dynamically link all NIC IDs associated with this VM
#   network_interface_ids = [
#     for nic_key, nic in each.value.nics : azurerm_network_interface.nic["${each.key}.${nic_key}"].id
#   ]

#   storage_image_reference {
#     publisher = each.value.storage_image_reference.publisher
#     offer     = each.value.storage_image_reference.offer
#     sku       = each.value.storage_image_reference.sku
#     version   = each.value.storage_image_reference.version
#   }

#   storage_os_disk {
#     name              = each.value.storage_os_disk.name
#     caching           = each.value.storage_os_disk.caching
#     create_option     = each.value.storage_os_disk.create_option
#     managed_disk_type = each.value.storage_os_disk.managed_disk_type
#   }

#   os_profile {
#     computer_name  = each.value.name
#     admin_username = "testadmin"
#     admin_password = "Password1234!"
#   }

#   os_profile_linux_config {
#     disable_password_authentication = false
#   }

#   tags = {
#     environment = "staging"
#   }
# }
