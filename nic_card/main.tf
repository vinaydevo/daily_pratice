resource "azurerm_network_interface" "nic" {
  count               = length(var.nic_name)
  name                = var.nic_name[count.index]
  location            = var.location
  resource_group_name = var.resource_group

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id[count.index]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_id[count.index]
  }
}