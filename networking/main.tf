resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  address_space       = var.address_space
  location            = var.vnet_location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "snet" {
  depends_on = [azurerm_virtual_network.vnet]
  for_each = { for s in var.subnets : s.name => s }
  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [each.value.address_prefix]

  
}