variable "subnets" {
  type = map(object({
    name             = string
    vnet_key         = string # Links to a key inside var.vnets
    rg_key           = string # Links to a key inside var.rgs
    address_prefixes = list(string)
  }))
}