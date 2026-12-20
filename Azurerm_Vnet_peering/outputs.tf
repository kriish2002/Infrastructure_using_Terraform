output "peering_ids" {
  description = "Virtual network peering IDs keyed by logical name."
  value       = { for key, peering in azurerm_virtual_network_peering.peering : key => peering.id }
}
