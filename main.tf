resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "tfstate" {    # Create multiple storage accounts using a map as input
  for_each                 = var.storage_accounts # this is the map , expand this resource  once per item in var.storage accounts
  name                     = each.value.name      # each.key --> map key (dev, prod)  and  each.value --> map value (name = "tfstatedev", "tfstateprod")
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS" #this creates 3 replicas within one datacenter with lowest cost option with basic protection against server rack and drive failures

  allow_blob_public_access = false    #Disabling public access - security purpose
  min_tls_version          = "TLS1_2" # Enforces secure TLS Compliance & security requirement

  blob_properties {
    versioning_enabled = true # Keeps previous versions of blobs and protects terraform state
    delete_retention_policy { #Soft delete Recover accidentally deleted state
      days = 7
    }
  }

  tags = {
    environment = each.key
    purpose     = "terraform-backend"

  }
}

resource "azurerm_storage_container" "tfstate" {
  for_each              = var.storage_accounts
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.tfstate[each.key].name
  container_access_type = "private"
}


