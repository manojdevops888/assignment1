module "resource_group" {
  source                 = "../../modules/azurerm_resource_group"
  resource_group_name     = var.resource_group_name
  resource_group_location = var.resource_group_location
  

}

module "virtual_network" {
  depends_on               = [module.resource_group]
  source                   = "../../modules/azurerm_virtual_network"
  vnet_config = var.vnet_config
}

module "subnet" {
 
  depends_on           = [module.resource_group, module.virtual_network]
  source               = "../../modules/azurerm_subnet"
  subnet_config = var.subnet_config
}
module "todo_public_ip" {
 
  source                  = "../../modules/azurerm_public_ip"
  depends_on              = [module.resource_group]
  public_ip_config = var.public_ip_config
  # public_ip_name         = each.value.public_ip_name
  resource_group_location = var.resource_group_location
  resource_group_name     = var.resource_group_name
}

module "nic" {
 
  nic_config = var.nic_config
  source                     = "../../modules/azurerm_nic"
  depends_on                 = [module.resource_group, module.virtual_network, module.subnet, module.todo_public_ip]
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
}
module "network_security_group" {
  for_each = var.nsg_config
  source   = "../../modules/azurerm_network_security_group"

  resource_group_name     = module.resource_group.name
  resource_group_location = module.resource_group.location
  nsg_name                = each.value.nsg_name
}

module "network_security_group_association" {
  for_each = var.nsg_config
  source   = "../../modules/azurerm_network_security_group_association"

  network_security_group_id = module.network_security_group[each.key].id
  network_interface_id      = module.nic[each.key].id
}



module "virtual_machine" {
  for_each = var.vm_config   # ya var.nsg_config

  source = "../../modules/azurerm_virtual_machine"

  vm_name                  = "test-${each.key}-vm"
  resource_group_name      = module.resource_group.name
  virtual_machine_location = var.virtual_machine_location

  network_interface_id = module.nic[each.key].id

  admin_username = each.value.admin_username
  admin_password = each.value.admin_password
  publisher      = each.value.publisher
  offer          = each.value.offer
  sku            = each.value.sku
  custom_data    = each.value.custom_data
  

}
