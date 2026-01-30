
variable "vmss" {
  description = "VM Scale Set configuration"
  type = map(object({
    vm_sku         = string
    instance_count = number
    extensions = map(object({
      publisher            = string
      type                 = string
      type_handler_version = string
      settings             = string
    }))
  }))
}
