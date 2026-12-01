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
	  tls = { 
		  source = "hashicorp/tls" 
      version = ">= 4.0" 
	  }
    local = {
      source  = "hashicorp/local"
      version = ">= 2.0"
    }
  }
}
provider "azuread" {
  tenant_id = local.tenant_id
}
provider "azurerm" {
  features {}
}
provider "local" {
}