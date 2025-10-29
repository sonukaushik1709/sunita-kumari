module "rg" {
  source   = "../child/rg"
  name     = "sonupandit125"
  location = "eastus"
}
module "rg" {
  source   = "../child/rg"
  name     = "sonupandit130"
  location = "eastus"
}




module "vent" {
  depends_on          = [module.rg]
  source              = "../child/vnet"
  name                = "ventsonupandit"
  resource_group_name = module.rg.resource_group_name
  location            = module.rg.location
  address_space       = ["10.0.0.0/16"]
}

module "frontend_subnet" {
  source               = "../child/subnet"
  depends_on           = [module.vent]
  name                 = "frontend_subnet"
  resource_group_name  = module.rg.resource_group_name
  virtual_network_name = module.vent.virtual_network_name
  address_prefixes     = ["10.0.1.0/24"]
}

module "backend_subnet" {
  source               = "../child/subnet"
  depends_on           = [module.vent]
  name                 = "backend_subnet"
  resource_group_name  = module.rg.resource_group_name
  virtual_network_name = module.vent.virtual_network_name
  address_prefixes     = ["10.0.2.0/24"]
}

module "pip_frontend" {
  depends_on          = [module.rg]
  source              = "../child/pip"
  name                = "pip_frontend"
  resource_group_name = module.rg.resource_group_name
  location            = module.rg.location
  allocation_method   = "Static"

}

module "pip_backend" {
  depends_on          = [module.rg]
  source              = "../child/pip"
  name                = "pip_backend"
  resource_group_name = module.rg.resource_group_name
  location            = module.rg.location
  allocation_method   = "Static"

}

module "frontend_nic" {
  source                        = "../child/nic"
  depends_on                    = [module.rg]
  name                          = "frontend_nict"
  location                      = module.rg.location
  resource_group_name           = module.rg.resource_group_name
  name_ip                       = "internal"
  private_ip_address_allocation = "Dynamic"
  subnet_name                   = "frontend_subnet"
  virtual_network_name          = module.vent.virtual_network_name
  pip_name                      = "pip_frontend"
}

module "backend_nic" {
  source                        = "../child/nic"
  depends_on                    = [module.rg]
  name                          = "backend_nic"
  location                      = module.rg.location
  resource_group_name           = module.rg.resource_group_name
  name_ip                       = "internal"
  private_ip_address_allocation = "Dynamic"
  subnet_name                   = "backend_subnet"
  virtual_network_name          = module.vent.virtual_network_name
  pip_name                      = "pip_backend"
}





module "frontend_nsg"{
  source = "../child/nsg"
  depends_on = [module.rg]
  name = "frontend_nsg"
  resource_group_name = module.rg.resource_group_name
  location = module.rg.location
}

module "backend_nsg"{
  source = "../child/nsg"
  depends_on = [module.rg]
  name = "backend_nsg"
  resource_group_name = module.rg.resource_group_name
  location = module.rg.location
}

module "forntend_nsg_assoc"{
  source = "../child/nsg_assoc"
  nsg_name ="frontend_nsg"
  subnet_name = "frontend_subnet"
  virtual_network_name =module.vent.virtual_network_name
  resource_group_name = module.rg.resource_group_name


}
module "backend_nsg_assoc"{
  source = "../child/nsg_assoc"
  nsg_name ="backend_nsg"
  subnet_name = "backend_subnet"
  virtual_network_name =module.vent.virtual_network_name
  resource_group_name = module.rg.resource_group_name


}

module "frontend_vm" {
  source                 = "../child/vm"
  name                   = "frontend_vm"
  location               = "East US"
  resource_group_name    = "sonupandit"
  # network_interface_id = "nic_frontend"
  vm_size                = "Standard_B1s"
  nic_name = "frontend_nict"
  storage_os_disk = "fronten_storage_os_disk"
}

module "backend_vm" {
  source                 = "../child/vm"
  name                   = "backend_vm"
  location               = "East US"
  resource_group_name    = "sonupandit"
  # network_interface_id = "nic_backend"
  vm_size                = "Standard_B1s"
  nic_name = "backend_nic"
  storage_os_disk = "backend_storage_os_disk"
}
