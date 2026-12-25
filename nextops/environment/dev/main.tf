module "resource_group" {
  source = "../../moduls/azurerm_resource_group"
  RGS    = var.RGS
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../moduls/azurerm_virtual_network"
  vnets      = var.vnets

}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../moduls/azurerm_subnet"
  subnets    = var.subnets
}
module "virtual_machine" {
  depends_on = [module.resource_group, module.key_vault]
  source     = "../../moduls/azurerm_virtual_matchen"
  vms        = var.vms
}

module "key_vault" {
  depends_on = [module.resource_group]
  source     = "../../moduls/azurerm_key_vault"
  KVS        = var.KVS

}
module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../moduls/Azurerm_public_IP"
  pips       = var.pips

}