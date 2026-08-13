

module "resource_group" {
  source = "../../modules/azurerm_resource_group"

  resource_group_dev = var.resource_group_dev
}

module "virtual_network" {
  source = "../../modules/azurerm_virtual_network"

  dev_virtual_network = var.dev_virtual_network
}

module "storage_account" {

  source = "../../modules/azurerm_storage_account"

  localstorage = var.localstorage
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  dev_subnet = var.dev_subnet
}

module "public_ip" {
  source        = "../../modules/azurerm_public_ip"
  dev_public_ip = var.dev_public_ip
}

module "network_security_group" {
  source                     = "../../modules/azurerm_network_security_group"
  dev_network_security_group = var.dev_network_security_group
}

module "network_interface" {
  source                 = "../../modules/azurerm_network_interface"
  network_interface_card = var.network_interface_card
}

module "virtual_machine" {
  source              = "../../modules/azurerm_linux_virtual_machine"
  dev_virtual_machine = var.dev_virtual_machine
}