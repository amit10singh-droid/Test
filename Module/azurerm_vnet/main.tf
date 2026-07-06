resource "azurerm_virtual_network" "vnet" {
    for_each = var.vnets
    name = each.value.name
    location = azurerm_resource_group.rgblock.location
    resource_group_name = azurerm_resource_group.rgblock.name
   address_space       = ["10.100.0.0/16"]
  
}