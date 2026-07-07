variable "bastions" { type = map(any) }
variable "vnets"    { type = map(any) }
variable "rgs"      { type = map(any) }

resource "azurerm_public_ip" "pip" {
  for_each            = var.bastions
  name                = "${each.value.name}-pip"
  allocation_method   = "Static"
  sku                 = "Standard"
  resource_group_name = var.rgs[each.value.rg_key].name
  location            = var.rgs[each.value.rg_key].location
}

resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bastions
  name                = each.value.name
  resource_group_name = var.rgs[each.value.rg_key].name
  location            = var.rgs[each.value.rg_key].location

  ip_configuration {
    name                 = "configuration"
    public_ip_address_id = azurerm_public_ip.pip[each.key].id
    subnet_id            = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.rgs[each.value.rg_key].name}/providers/Microsoft.Network/virtualNetworks/${var.vnets[each.value.vnet_key].name}/subnets/AzureBastionSubnet"
  }
}

data "azurerm_client_config" "current" {}
