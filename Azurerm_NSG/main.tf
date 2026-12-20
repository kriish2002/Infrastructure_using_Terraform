resource "azurerm_network_security_group" "nsg" {
  for_each = var.test_nsg

  name                = each.value.network_security_group_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

locals {
  # Retain rule keys for the existing web-nsg example to avoid address changes.
  # Other groups use a group-qualified key to keep same-named rules distinct.
  rules = merge({}, [
    for nsg_key, nsg in var.test_nsg : {
      for rule_name, rule in nsg.rule : (nsg_key == "web-nsg" ? rule_name : "${nsg_key}/${rule_name}") => {
        nsg_key = nsg_key
        name    = rule_name
        config  = rule
      }
    }
  ]...)
}

resource "azurerm_network_security_rule" "rule" {
  for_each = local.rules

  name                        = each.value.name
  priority                    = each.value.config.priority
  direction                   = each.value.config.direction
  access                      = each.value.config.access
  protocol                    = each.value.config.protocol
  source_port_range           = each.value.config.source_port_range
  destination_port_range      = each.value.config.destination_port_range
  source_address_prefix       = each.value.config.source_address_prefix
  destination_address_prefix  = each.value.config.destination_address_prefix
  resource_group_name         = azurerm_network_security_group.nsg[each.value.nsg_key].resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_key].name
}
