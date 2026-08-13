resource "azurerm_virtual_network" "vm_virtual_network" {
  for_each = var.dev_virtual_network

  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = var.dev_virtual_network[each.key].address_space

}