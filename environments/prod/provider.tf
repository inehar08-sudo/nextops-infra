terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "REPLACE_WITH_PROD_STATE_RESOURCE_GROUP"
    storage_account_name = "REPLACE_WITH_PROD_STATE_STORAGE_ACCOUNT"
    container_name       = "tfstate"
    key                  = "nextops-prod.tfstate"
  }
}

provider "azurerm" {
  features {}
}
