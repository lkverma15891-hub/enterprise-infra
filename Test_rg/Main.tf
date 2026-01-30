variable "love1" {
    type = map(any)
}

resource "azurerm_resource_group" "love" {
    for_each     = var.love1
    name         = each.value.name
    location     = each.value.location
    managed_by   = lookup(each.value, "managed_by" , {})
    

}
