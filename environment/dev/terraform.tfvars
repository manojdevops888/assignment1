resource_group_name      = "test-ppinfra-rg"
resource_group_location  = "northeurope"
vnet_config = {
  vnet1 = {
    resource_group_name        = "test-ppinfra-rg"
    resource_group_location   = "northeurope"
    virtual_network_name       = "test_vnet"
    virtual_network_location  = "northeurope"
    address_space              = ["192.168.0.0/16"]
  }
}

subnet_config = {
  subnet1 = {
    subnet_name            = "frontend-subnet"
    address_prefixes       = ["192.168.1.0/24"]
    resource_group_name    = "test-ppinfra-rg"
    virtual_network_name   = "test_vnet"
  }
  subnet2 = {
    subnet_name            = "backend-subnet"
    address_prefixes       = ["192.168.2.0/24"]
    resource_group_name    = "test-ppinfra-rg"
    virtual_network_name   = "test_vnet"
  }

}
public_ip_config = {
  pip1 = {
    public_ip_name            = "test-pip"
    resource_group_name       = "test-ppinfra-rg"
    resource_group_location  = "northeurope"
  }
 

  pip2 = {
    public_ip_name            = "test-pip-backend"
    resource_group_name       = "test-ppinfra-rg"
    resource_group_location  = "northeurope"
  }
}
nic_config = {
  nic1 = {
    nic_name              = "test-nic"
    subnet_name           = "frontend-subnet"
    virtual_network_name  = "test_vnet"
    resource_group_name   = "test-ppinfra-rg"
    public_ip_name        = "test-pip"
  }
  nic2 = {
    nic_name              = "test-nic-backend"
    subnet_name           = "backend-subnet"
    virtual_network_name  = "test_vnet"
    resource_group_name   = "test-ppinfra-rg"
    public_ip_name        = "test-pip-backend"
  }
}
network_interface_location = "northeurope"

vm_config = {
  "frontend" = {
    nic_name       = "test-nic-frontend"
    admin_username = "frontendAdmin"
    admin_password = "Manoj@123"
    publisher      = "Canonical"
    offer          = "0001-com-ubuntu-server-jammy"
    sku            = "22_04-lts"
    custom_data    = "frontend.sh"
  }
  "backend" = {
    nic_name       = "test-nic-backend"
    admin_username = "backendAdmin"
    admin_password = "backend#1Pass"
    publisher      = "Canonical"
    offer          = "0001-com-ubuntu-server-focal"
    sku            = "20_04-lts"
    custom_data    = "backend.sh"


  }
}
virtual_machine_location = "northeurope"

nsg_config = {
  "nsgfrontend1" = {
    nic_name = "test-nic-frontend"
    nsg_name = "test-nsg-frontend"
  }
  "nsgbackend" = {
    nic_name = "test-nic-backend"
    nsg_name = "test-nsg-backend"
  }
}