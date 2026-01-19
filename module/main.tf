module "rg" {
  source   = "../resource_group"
  name     = "africarg"
  location = "West US 2"
}

module "vnet" {
  depends_on = [module.rg]
  source              = "../networking"
  vnet_name           = "africavnet"
  address_space       = ["10.0.1.0/28"]
  vnet_location       = module.rg.resource_group_location
  resource_group_name = module.rg.resource_group_name
  subnets = [
    {
      name           = "africaf"
      address_prefix = "10.0.1.0/29"
    },
    {
      name           = "africab"
      address_prefix = "10.0.1.8/29"
    }
  ]
}

module "pip" {
  depends_on = [module.rg]
  source = "../public_ip"
  pip_name                = ["frontend-pip", "backend-pip"]
  resource_group_name     = module.rg.resource_group_name
  resource_group_location = module.rg.resource_group_location
}

module "nic" {
  depends_on = [module.rg]
  source         = "../nic_card"
  nic_name       = ["nicf", "nicb"]
  location       = module.rg.resource_group_location
  resource_group = module.rg.resource_group_name
  subnet_id      = module.vnet.subnet_id
  public_ip_id = module.pip.public_ip_id
}


module "vm" {
  depends_on = [module.rg]
  source = "../virtual_machine"
  vm_name = ["frontend-vm", "backend-vm"]
  location            = module.rg.resource_group_location
  resource_group_name = module.rg.resource_group_name
  vm_size = "Standard_D2s_v3"
  nic_id = module.nic.nic_id
  admin_username = "testadmin"
  admin_password = "Password1234!"
}


