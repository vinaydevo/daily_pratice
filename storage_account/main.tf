resource "azurerm_resource_group" "rg1" {
  name     = var.name
  location = var.location
}
resource "azurerm_storage_account" "storage1" {
  name                     = "narendramodi2029"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = var.account_tier
  account_replication_type = "LRS"

}

resource "azurerm_storage_container" "container" {
  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.storage1.id
  container_access_type = "private"
}


