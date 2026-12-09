output "resource_group_ids" {
  description = "Resource group IDs keyed by input map key."
  value       = { for key, rg in azurerm_resource_group.resources : key => rg.id }
}

output "resource_group_names" {
  description = "Resource group names keyed by input map key."
  value       = { for key, rg in azurerm_resource_group.resources : key => rg.name }
}
