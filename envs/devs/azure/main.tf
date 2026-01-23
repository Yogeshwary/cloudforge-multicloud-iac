terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

resource "azurerm_resource_group" "this" {
  name     = "cloudforge-dev-rg"
  location = var.location
}

module "iam" {
  source         = "../../../modules/iam/azure"
  identity_name  = "cloudforge-dev-identity"
  resource_group = azurerm_resource_group.this.name
  location       = var.location
  scope          = azurerm_resource_group.this.id
}


resource "azurerm_resource_group" "this" {
  name     = "cloudforge-dev-rg"
  location = "Central India"
}

module "network" {
  source         = "../../../modules/network/azure"
  vnet_name      = "cloudforge-vnet"
  location       = "Central India"
  resource_group = azurerm_resource_group.this.name
}

module "storage" {
  source         = "../../../modules/storage/azure"
  storage_name   = "cfdevstorage123"
  location       = "Central India"
  resource_group = azurerm_resource_group.this.name
}

module "monitoring" {
  source         = "../../../modules/monitoring/azure"
  name           = "cloudforge-law"
  location       = var.location
  resource_group = azurerm_resource_group.this.name
}
