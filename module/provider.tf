terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}



provider "azurerm" {
  features {}
  subscription_id = "dac83ab8-dcdd-45d2-9e43-fcc747383061"

}
