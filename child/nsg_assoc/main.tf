resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  subnet_id                 = data.azurerm_subnet.subnet.id
  network_security_group_id = data.azurerm_network_security_group.data_nsg.id
}


data "azurerm_network_security_group" "data_nsg" {
  name                = var.nsg_name
  resource_group_name = var.resource_group_name
}

data "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = var.virtual_network_name
  resource_group_name  = var.resource_group_name
}

variable "nsg_name"{}
variable "subnet_name"{}
variable "virtual_network_name"{}
variable "resource_group_name"{}