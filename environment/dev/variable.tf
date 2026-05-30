variable "location" {
  type = string
}

variable "rg_name" {
  type = string
}

variable "vnets" {
  type = map(object({
    name    = string
    address = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    name    = string
    address = list(string)
  }))
}

variable "vms" {
  type = map(object({
    size = string
  }))
}