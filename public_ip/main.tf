resource "azurerm_public_ip" "pip" {
  count               = length(var.pip_name)
  name                = var.pip_name[count.index]
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  allocation_method   = "Static"

}