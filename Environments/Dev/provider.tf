terraform {
  backend "azurerm" {
    resource_group_name  = "amal-strg-modules"
    storage_account_name = "modulestorageamal"
    container_name       = "dev-container"
    key                  = "dev.tfsate"

  }
}
provider "azurerm" {
  features {}

}