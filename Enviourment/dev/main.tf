

module "resource_groups" {
  source = "../../Module/azurerm_resourcegroup"
  rgs=var.rgs
  
}
# 1. Resource Groups Module

module "vnet" {
  depends_on = [ module.resource_groups ]
  source = "../../Module/azurerm_vnet"
  vnets = var.vnets
  
}

module "subnet" {
  depends_on = [ module.networking,module.resource_groups]
  source = "../../Module/azurerm_subnet"
  subnets=var.subnets
  
}
# 2. Networking Module (VNets & Subnets)
