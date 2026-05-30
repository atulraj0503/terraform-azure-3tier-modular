module "rg" {

  source = "../../modules/resource_group"

  rg_name = var.rg_name

  location = var.location

}


module "network" {

  source = "../../modules/network"


  rg_name = module.rg.rg_name

  location = var.location


  vnets = var.vnets


}



module "vm" {

source = "../../modules/vm"

rg_name = module.rg.rg_name

location = var.location

vms = var.vms

subnet_ids = module.subnet.subnet_ids

}
module "subnet" {

source = "../../modules/subnet"

rg_name = module.rg.rg_name

vnet_name = module.network.vnet_name

subnets = var.subnets

}