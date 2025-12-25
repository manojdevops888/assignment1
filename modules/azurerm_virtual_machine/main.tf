resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vm_name
  location            = var.virtual_machine_location
  resource_group_name = var.resource_group_name
  size                = "Standard_DS2_v2"

  admin_username = var.admin_username
  admin_password = var.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    var.network_interface_id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = "latest"
  }

  custom_data = base64encode(file(var.custom_data))
}
