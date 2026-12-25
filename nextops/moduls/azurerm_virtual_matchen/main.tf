resource "azurerm_network_interface" "NIC" {
    for_each = var.vms
  name                = each.value.nic_name
  location            = each.value.location 
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}


resource "azurerm_linux_virtual_machine" "virtual_machine" {
  for_each              = var.vms
  name                  = each.value.vm_name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  vm_size               = each.value.vm_size
  admin_username = each.value.admin_username
  admin_password = data.azurerm_key_vault_secret.admin_password[each.key].value
  disable_password_authentication = false


    network_interface_ids = [
      data.azurerm_network_interface.NIC[each.key].id
      ]

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
  os_disk {
    caching           = "ReadWrite"
    storage_account_type = "Standard_LRS"
    }
}