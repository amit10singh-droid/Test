# 1. Resource Groups Module
module "resource_groups" {
  source = "../../modules/azurerm_resourcegroup"
  rgs    = var.rgs
}


# 2. VNet Module
module "vnet" {
  depends_on = [module.resource_groups]
  source     = "../../modules/azurerm_vnet"
  vnets      = var.vnets
  rgs        = var.rgs
}

# 3. Subnet Module
module "subnet" {
  depends_on = [module.vnet, module.resource_groups]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  vnets      = var.vnets
  rgs        = var.rgs
}

# 4. Bastion Module
module "bastion" {
  depends_on = [module.subnet]
  source     = "../../modules/azurerm_bastion"
  bastions   = var.bastions
  vnets      = var.vnets
  rgs        = var.rgs
}
