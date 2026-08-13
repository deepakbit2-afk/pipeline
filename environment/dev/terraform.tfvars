resource_group_dev = {
  "rg-dev-01" = {
    name     = "rg-dev-01"
    location = "East US"
  },
  "rg-dev-02" = {
    name     = "rg-dev-02"
    location = "West US"
  }
}

localstorage = {
  "storageaccount-dev-01" = {
    resource_group_name = "rg-dev-01"
    name                = "storageaccountdev01"
    location            = "East US"

    tags = {
      Environment = "Dev"
      Owner       = "Deepak"
    }
  },

  "storageaccount-dev-02" = {
    resource_group_name = "rg-dev-02"
    name                = "storageaccountdev02"
    location            = "West US"

    tags = {
      Environment = "Dev"
      Owner       = "Deepak"
    }
  }
}


dev_subnet = {

  subnet1 = {

    name                 = "subnet-dev-01"
    resource_group_name  = "rg-dev-01"
    virtual_network_name = "vnet-dev-01"
    address_prefixes     = ["10.0.1.0/24"]

  }

  subnet2 = {

    name                 = "subnet-dev-02"
    resource_group_name  = "rg-dev-02"
    virtual_network_name = "vnet-dev-02"
    address_prefixes     = ["10.1.1.0/24"]

  }

}

dev_public_ip = {
  "public-ip-dev-01" = {
    allocation_method   = "Static"
    name                = "public-ip-dev-01"
    location            = "East US"
    resource_group_name = "rg-dev-01"
  },
  "public-ip-dev-02" = {
    allocation_method   = "Static"
    name                = "public-ip-dev-02"
    location            = "West US"
    resource_group_name = "rg-dev-02"
  }
}

dev_network_security_group = {
  "nsg-dev-01" = {
    name                = "nsg-dev-01"
    location            = "East US"
    resource_group_name = "rg-dev-01"
  },
  "nsg-dev-02" = {
    name                = "nsg-dev-02"
    location            = "West US"
    resource_group_name = "rg-dev-02"
  }
}

network_interface_card = {
  "nic-dev-01" = {
    name                = "nic-dev-01"
    location            = "East US"
    resource_group_name = "rg-dev-01"
    subnet_id           = "/subscriptions/your-subscription-id/resourceGroups/rg-dev-01/providers/Microsoft.Network/virtualNetworks/vnet-dev-01/subnets/subnet-dev-01"
    private_ip_address  = "10.0.1.10"
  }


  nic-dev-02 = {
    name                = "nic-dev-02"
    location            = "West US"
    resource_group_name = "rg-dev-02"
    subnet_id           = "/subscriptions/your-subscription-id/resourceGroups/rg-dev-02/providers/Microsoft.Network/virtualNetworks/vnet-dev-02/subnets/subnet-dev-02"
    private_ip_address  = "10.1.1.10"
  }
}

dev_virtual_network = {
  "vnet-dev-01" = {
    name                = "vnet-dev-01"
    location            = "East US"
    resource_group_name = "rg-dev-01"
    address_space       = ["10.0.0.0/16"]
  },

  "vnet-dev-02" = {
    name                = "vnet-dev-02"
    location            = "West US"
    resource_group_name = "rg-dev-02"
    address_space       = ["10.1.0.0/16"]
  }
}

dev_virtual_machine = {
  "vm-dev-01" = {
    name                  = "vm-dev-01"
    location              = "East US"
    resource_group_name   = "rg-dev-01"
    network_interface_ids = ["/subscriptions/your-subscription-id/resourceGroups/rg-dev-01/providers/Microsoft.Network/networkInterfaces/nic-dev-01"]
    vm_size               = "Standard_DS1_v2"
    admin_username        = "adminuser"
    admin_password        = "P@ssw0rd1234!"
  },

  "vm-dev-02" = {
    name                  = "vm-dev-02"
    location              = "West US"
    resource_group_name   = "rg-dev-02"
    network_interface_ids = ["/subscriptions/your-subscription-id/resourceGroups/rg-dev-02/providers/Microsoft.Network/networkInterfaces/nic-dev-02"]
    vm_size               = "Standard_DS1_v2"
    admin_username        = "adminuser"
    admin_password        = "P@ssw0rd1234!"
  }
}

dev_virtual_network1 = {
  "vnet-dev-03" = {
    name                = "vnet-dev-03"
    location            = "Central US"
    resource_group_name = "rg-dev-01"
    address_space       = ["10.2.0.0/16"]
  }
  vnet-dev-04 = {
    name                = "vnet-dev-04"
    location            = "North Central US"
    resource_group_name = "rg-dev-02"
    address_space       = ["10.3.0.0/16"]
  }
}
