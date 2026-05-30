resource "azurerm_virtual_network" "vnet" {

for_each = var.vnets


name = each.value.name

address_space = each.value.address

resource_group_name = var.rg_name

location = var.location


}