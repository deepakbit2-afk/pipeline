resource "azurerm_network_security_group" "nsg_dev" {
  for_each            = var.dev_network_security_group
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}