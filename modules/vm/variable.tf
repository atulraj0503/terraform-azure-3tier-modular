variable "rg_name" {
type = string
}


variable "location" {
type = string
}


variable "vms" {
type = map(any)
}


variable "subnet_ids" {
type = map(any)
}