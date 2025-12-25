
data "azurerm_subnet" "mynicsubnet" {
  for_each = var.nic_config
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name

}
data "azurerm_public_ip" "mynicpip" {
  for_each = var.nic_config
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}
# data "azurerm_resource_group" "rg" {
#   for_each = var.nic_config
#   name     = each.value.resource_group_name
# }

# data "azurerm_subnet" "mynicsubnet" {
#   for_each = var.nic_config

#   name                 = each.value.subnet_name
#   virtual_network_name = each.value.virtual_network_name
#   resource_group_name  = each.value.resource_group_name
# }

# data "azurerm_public_ip" "mynicpip" {
#   for_each = var.nic_config

#   name                = each.value.public_ip_name
#   resource_group_name = each.value.resource_group_name
# }
