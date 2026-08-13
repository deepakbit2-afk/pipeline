resource "azurerm_virtual_machine" "vm" {
  for_each = var.dev_virtual_machine

  name                  = each.key
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = var.dev_virtual_machine[each.key].network_interface_ids
  vm_size               = var.dev_virtual_machine[each.key].vm_size

  storage_os_disk {
    name              = "${each.key}-osdisk"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  os_profile {
    computer_name  = each.key
    admin_username = var.dev_virtual_machine[each.key].admin_username
    admin_password = var.dev_virtual_machine[each.key].admin_password
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }

}