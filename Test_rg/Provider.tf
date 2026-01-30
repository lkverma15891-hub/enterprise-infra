terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
  backend "azurerm" {
     resource_group_name  = "RS1234"
     storage_account_name = "tfstaterak4321"
     container_name       = "tfstates"
     key                  = "dev.terraform.tfstate"
   }
}

provider "azurerm" {
  features {}
  subscription_id = "8c512603-6b99-4d47-9d27-a573899ff4aa"
  # Configuration options
}