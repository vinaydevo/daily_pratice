output "resource_group_name" {
  value       = azurerm_resource_group.rgs.name
  description = "Name of the Azure Resource Group"
}

output "resource_group_id" {
  value       = azurerm_resource_group.rgs.id
  description = "Resource ID of the Azure Resource Group"
}

output "resource_group_location" {
  value       = azurerm_resource_group.rgs.location
  description = "Resource location of the Azure Resource Group"
}