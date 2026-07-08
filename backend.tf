terraform {
  backend "azurerm" {
    resource_group_name  = "n01682844-tfstate-rg"
    storage_account_name = "n01682844tfstate"
    container_name       = "tfstate"
    key                  = "assignment1-n01682844.tfstate"
  }
}
