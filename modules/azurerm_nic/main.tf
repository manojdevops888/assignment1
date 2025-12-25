
resource "azurerm_network_interface" "mynic" {
  for_each = var.nic_config

  name                = each.value.nic_name
 location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = data.azurerm_subnet.mynicsubnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = data.azurerm_public_ip.mynicpip[each.key].id
  }
}

