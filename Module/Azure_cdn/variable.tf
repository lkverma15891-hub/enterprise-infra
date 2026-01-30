
variable "cdn" {
  description = "Map of CDN profiles"
  type = map(object({
    location            = string
    resource_group_name = string
    sku                 = string
  }))
}

variable "cdn_endpoint" {
  description = "Map of CDN endpoints"
  type = map(object({
    name                = string
    profile_name        = string
    location            = string
    resource_group_name = string
  }))
}


