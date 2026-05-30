variable "subnets" {
  type = map(object({
    name = string
    address = list(string)
  }))
}


variable "rg_name" {
  type = string
}


variable "vnet_name" {
  type = string
}