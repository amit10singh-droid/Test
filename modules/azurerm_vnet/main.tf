variable "vnets" { type = map(any) }
variable "rgs"   { type = map(any) }

resource "azurerm_virtual_network" "vnet" {
  for_each            = var.vnets
  name                = each.value.name
  address_space       = each.value.address_space
  resource_group_name = var.rgs[each.value.rg_key].name
  location            = var.rgs[each.value.rg_key].location
}
