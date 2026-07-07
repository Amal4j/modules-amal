module "rg" {
  source = "../../Modules/azurerm_resource_group"
  map-rg = var.rg-name
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../Modules/azurerm_virtual_network"
  map-vnet   = var.vnet-name
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../Modules/azurerm_subnet"
  map-subnet = var.map-subnet
}

module "vm" {
  depends_on = [module.subnet]
  source     = "../../Modules/azurerm_virtual_machine"
  map-vm     = var.map-vm
  map-nic    = var.map-nic
  map-pip    = var.map-pip
  map-subnet = var.map-subnet
}