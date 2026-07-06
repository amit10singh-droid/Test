variable "vnets" {
  type = map(object({
    name          = string
    rg_key        = string # Links to a key inside var.rgs
    address_space = list(string)
    subnets = map(object({
      address_prefixes = list(string)
    }))
  }))
}