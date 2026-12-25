subnets = {
    subnet = {
         name                 = dev_nextops_subnet
  resource_group_name  = "nextops_backend_RG"
  virtual_network_name = "dev_nextops_vnet"
  
  address_prefixes     = ["10.0.0.0/24"]

    }
}