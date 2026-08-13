resource "azurerm_public_ip" "dev_public_ip" {
  for_each            = var.dev_public_ip
  allocation_method   = "Static"
  name                = each.value.name
  location            = var.dev_public_ip[each.key].location
  resource_group_name = var.dev_public_ip[each.key].resource_group_name

}