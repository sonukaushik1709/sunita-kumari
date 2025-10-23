resource "azurerm_network_interface" "nic"{
    name = var.name
    location = var.location
    resource_group_name = var.resource_group_name
    ip_configuration {
        name = var.name_ip
          subnet_id  = data.azurerm_subnet.subnet.id
          public_ip_address_id = data.azurerm_public_ip.pip.id
           private_ip_address_allocation = var.private_ip_address_allocation
    }
}

# resource "azurerm_network_interface" "backend_nic"{
#     name = var.name
#     location = var.location
#     resource_group_name = var.resource_group_name
#     ip_configuration {
#         name = var.name_ip
#           subnet_id  = data.azurerm_subnet.subnet.id
#           public_ip_address_id = data.azurerm_public_ip.pip.id
#            private_ip_address_allocation = var.private_ip_address_allocation
#     }
# }





data "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = var.virtual_network_name
  resource_group_name  = var.resource_group_name
}

data "azurerm_public_ip" "pip" {
  name                = var.pip_name
  resource_group_name = var.resource_group_name
}


# variable "name" {}
# variable "location" {}
# variable "resource_group_name" {}
# variable "private_ip_address_allocation" {}
# variable "name_ip" {}
# variable "subnet_name" {}
# variable "virtual_network_name" {}
# variable "pip_name"{}