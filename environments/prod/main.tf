module "azurerm_rg" {
  source          = "../../modules/azurerm_rg"
  resource_groups = var.resource_groups
}

module "azurerm_vnet" {
  source           = "../../modules/azurerm_vnet"
  virtual_networks = var.virtual_networks

  depends_on = [module.azurerm_rg]
}

module "azurerm_snet" {
  source  = "../../modules/azurerm_snet"
  subnets = var.subnets

  depends_on = [module.azurerm_vnet]
}

module "azurerm_linux_vm" {
  source    = "../../modules/azurerm_linux_vm"
  linux_vms = var.linux_vms

  depends_on = [module.azurerm_snet]
}
