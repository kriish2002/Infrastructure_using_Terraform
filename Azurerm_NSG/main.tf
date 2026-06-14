resource "azurerm_network_security_group" "nsg" {
  for_each = var.test_nsg

  name                = each.value.network_security_group_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}




resource "azurerm_network_security_rule" "rule" {

  for_each = var.test_nsg["web-nsg"].rule

  name                        = each.key
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix

  resource_group_name         = "rg-check"
  network_security_group_name = "check-nsg"
}