variable "resource_group" {
  description = "Name of the Azure resource group."
  type        = string

  validation {
    condition     = length(trimspace(var.resource_group)) > 0
    error_message = "Resource group name must not be empty."
  }
}
