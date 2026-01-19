terraform {
  backend "azurerm" {
    resource_group_name  = "mohan"
    storage_account_name = "narendramodi2029"
    container_name       = "backup-container"
    key                  = "test.terraform.tfstate"
  }
}
