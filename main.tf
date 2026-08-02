module "resource_group" {
  source = "../Prod/azurerm_resource_block"
rgs = var.rgs
}
module "virtual_network" {
    depends_on = [ module.resource_group ]
    source = "../Prod/azurerm_virtual_network"
    vnet = var.vnet  
}
module "subnet" {
  depends_on = [ module.virtual_network ]
  source = "../Prod/azurerm_subnet"
  subnet = var.subnet
  
}
module "public_ip" {
  depends_on = [ module.subnet ]
  source = "../Prod/azurerm_public_ip"
  pip = var.pip
}
module "virtual_machine" {
  depends_on = [ module.public_ip ]
  source = "../Prod/azurerm_virtual_machine"
  vms = var.vms
  
}
