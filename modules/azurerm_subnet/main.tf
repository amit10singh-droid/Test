variable "subnets" { type = map(any) }
variable "vnets"   { type = map(any) }
variable "rgs"     { type = map(any) }

resource "azurerm_subnet" "subnet" {
  for_each             = var.subnets
  name                 = each.value.name
  address_prefixes     = each.value.address_prefixes
  virtual_network_name = var.vnets[each.value.vnet_key].name
  resource_group_name  = var.rgs[each.value.rg_key].name
}
