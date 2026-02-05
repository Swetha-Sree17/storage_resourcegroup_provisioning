terraform {
  required "provider" {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.0.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "1415318f-9ef0-4f69-a458-b4e1464a3fb3"

}
