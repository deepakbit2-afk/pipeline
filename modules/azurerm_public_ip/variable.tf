variable "dev_public_ip" {
  type = map(object({
    allocation_method   = string
    name                = string
    location            = string
    resource_group_name = string
  }))
}