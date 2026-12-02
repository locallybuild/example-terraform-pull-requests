terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

# Set by `locally run`, to a region Locally knows about.
variable "location" {
  type = string
}

resource "azurerm_resource_group" "photos" {
  name     = "photos"
  location = var.location
  
  tags = {
    "Hello": "World"
  }
}

resource "azurerm_storage_account" "photos" {
  name                     = "photosapp"
  resource_group_name      = azurerm_resource_group.photos.name
  location                 = azurerm_resource_group.photos.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "uploads" {
  name               = "uploads"
  storage_account_id = azurerm_storage_account.photos.id
}

resource "azurerm_storage_queue" "thumbnails" {
  name               = "thumbnails"
  storage_account_id = azurerm_storage_account.photos.id
}

output "storage_account_name" {
  value = azurerm_storage_account.photos.name
}

output "uploads_container_name" {
  value = azurerm_storage_container.uploads.name
}
