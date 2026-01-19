output "vnet_id" {
  value       = azurerm_virtual_network.vnet.id
  description = "ID of the Virtual Network"
}
output "vnet_name" {
  value       = azurerm_virtual_network.vnet.name
  description = "Name of the Virtual Network"
}
output "subnet_id" {
    value = [
    azurerm_subnet.snet["africaf"].id,
    azurerm_subnet.snet["africab"].id
  ]
  description = "List of subnet IDs"
}

output "subnet_id_map" {
  value       = { for k, s in azurerm_subnet.snet : k => s.id }
  description = "Map of subnet name to subnet ID"
}

