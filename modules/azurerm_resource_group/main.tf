resource "azurerm_resource_group" "mediation_resource_group" {
  for_each = var.resource_group_dev
  name     = each.value.name
  location = each.value.location
}