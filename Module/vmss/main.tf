resource "azurerm_virtual_machine_scale_set" "vmss" {
  for_each = var.vmss

  name                = "vmss-${each.key}"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location

  sku {
    name     = each.value.vm_sku
    tier     = "Standard"
    capacity = each.value.instance_count
  }

  identity {
    type = "SystemAssigned"
  }

  dynamic "extension" {
    for_each = each.value.extensions
    content {
      name                 = extension.key
      publisher            = extension.value.publisher
      type                 = extension.value.type
      type_handler_version = extension.value.type_handler_version
      settings             = extension.value.settings
    }
  }
}
