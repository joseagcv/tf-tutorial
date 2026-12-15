terraform {

  backend "azurerm" {
    resource_group_name  = "rg-albertog-devops"
    storage_account_name = "devopsmlw8410119546"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}


provider "azurerm" {
  features {}
}