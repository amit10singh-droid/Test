variable "rgs" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    name          = string
    rg_key        = string
    address_space = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    name             = string
    vnet_key         = string
    rg_key           = string
    address_prefixes = list(string)
  }))
}

variable "bastions" {
  type = map(object({
    name     = string
    rg_key   = string
    vnet_key = string
  }))
}
