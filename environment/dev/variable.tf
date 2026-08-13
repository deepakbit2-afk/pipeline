variable "resource_group_dev" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "localstorage" {
  type = map(object({
    resource_group_name = string
    name                = string
    location            = string
  }))
}



variable "dev_subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "dev_public_ip" {
  type = map(object({
    allocation_method   = string
    name                = string
    location            = string
    resource_group_name = string
  }))
}



variable "dev_network_security_group" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}


variable "network_interface_card" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_id           = string
    private_ip_address  = string
  }))
}


variable "dev_virtual_machine" {
  type = map(object({
    name                  = string
    location              = string
    resource_group_name   = string
    network_interface_ids = list(string)
    vm_size               = string
    admin_username        = string
    admin_password        = string
  }))

}

variable "dev_virtual_network" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))

  default = {
    vnet1 = {
      name                = "dev-vnet1"
      location            = "East US"
      resource_group_name = "dev-rg"
      address_space       = ["10.0.0.0/16"]
    }
    vnet2 = {
      name                = "dev-vnet2"
      location            = "West US"
      resource_group_name = "dev-rg"
      address_space       = ["10.1.0.0/16"]
    }
  }
}

variable "dev_virtual_network1" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}