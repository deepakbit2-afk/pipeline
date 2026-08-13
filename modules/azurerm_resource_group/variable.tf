variable "resource_group_dev" {
  type = map(object({
    name     = string
    location = string
  }))
}