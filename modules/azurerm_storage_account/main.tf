resource "azurerm_storage_account" "localstorage" {
  for_each = var.localstorage

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Map tags dynamically from each value in your variable
  # check if tags exist in the variable, if not, use an empty map.
  tags = try(each.value.tags, {})
}
