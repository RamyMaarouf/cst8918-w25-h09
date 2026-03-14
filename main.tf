terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0" # Matches the v4.64.0 you just installed
    }
  }
}

provider "azurerm" {
  features {} # This empty block is the mandatory part!
}

# --- Your existing code below ---

resource "azurerm_resource_group" "aks_rg" {
  name     = "maar0006-AKS-RG"
  location = "Canada Central"
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "maar0006-aks-cluster"
  location            = azurerm_resource_group.aks_rg.location
  resource_group_name = azurerm_resource_group.aks_rg.name
  dns_prefix          = "maar0006aks"
  kubernetes_version  = "1.33"

  default_node_pool {
    name                 = "default"
    vm_size              = "Standard_B2s"
    auto_scaling_enabled = true 
    min_count            = 1
    max_count            = 3
  }

  identity {
    type = "SystemAssigned"
  }
}