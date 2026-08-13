variable "localstorage" {
  type = map(object({
    resource_group_name = string
    name                = string
    location            = string
  }))
}





