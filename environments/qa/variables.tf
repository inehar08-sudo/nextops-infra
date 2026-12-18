variable "subscription_id" {
  type = string
}

variable "resource_groups" {
  type = map(any)
}

variable "virtual_networks" {
  type = map(any)
}

variable "subnets" {
  type = map(any)
}

variable "linux_vms" {
  type = map(any)
}
