variable "bastions" {
  type = map(object({
    name        = string
    rg_name     = string
    location    = string
    subnet_id   = string
  }))
}
