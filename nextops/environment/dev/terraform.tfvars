RGS = {
  
  RG1 = {
    name     = "dev_nextops_RG"
    location = "central india"
  }
}
vnets = {
  vnet1 = {
    name                = "dev_nextops_vnet"
    resource_group_name = "nextops_backend_RG"
    address_space       = ["10.0.0.0/16"]

  }
}

subnets = {
  subnet = {
    name                 = "dev_nextops_subnet"
    resource_group_name  = "nextops_backend_RG"
    virtual_network_name = "dev_nextops_vnet"

    address_prefixes = ["10.0.0.0/24"]

  }
}

pips = {
  pip1 = {
    name                = "dev_VM_pip"
    resource_group_name = "dev_nextops_RG"
    location            = "central inida"
    allocation_method   = "Static"
  }
}

KVS = {
  kv1 = {
    key_vault_name = "dev_nextops_kv"
    location       = "central india"
    rg_name        = "dev_nextops_RG"
    secret_name    = "admin-password"
  }
}
