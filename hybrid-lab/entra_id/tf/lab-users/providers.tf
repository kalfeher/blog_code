terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = ">= 3.1.0"
    }
    azurerm = { 
		  source = "hashicorp/azurerm" 
      version = ">= 3.0" 
	  } 
    random = {
      source  = "hashicorp/random"
      version = ">= 3.9"
    }
  }
}
provider "azuread" {
  tenant_id = local.tenant_id
}
provider "azurerm" {
  features {}
}