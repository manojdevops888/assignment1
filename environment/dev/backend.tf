terraform {
  backend "azurerm" {
    resource_group_name  = "manoj-back-rg"
    storage_account_name = "manojbackendstg"
    container_name       = "myblobcontainer"
    key                  = "mytodoapp.tfstate"
  }
}