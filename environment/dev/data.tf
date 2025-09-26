data "azurerm_key_vault" "keyvault" {
  name                = "tijori"
  resource_group_name = "bappa-remotestate-rg"
}

data "azurerm_key_vault_secret" "username" {
  name         = "tijoriname"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}

data "azurerm_key_vault_secret" "password" {
  name         = "tijoripassword"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}

data "azurerm_subnet" "bsub" {
    depends_on = [ module.bastion_subnet, module.rg ]
  name                 = var.bastionsubnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}

output "subnet_id" {
  value = data.azurerm_subnet.bsub.id
}

data "azurerm_public_ip" "pipdata" {
    depends_on = [ module.pip ]
  name                = var.pip_name
  resource_group_name = var.rg_name
}


data "azurerm_subnet" "frsub" {
    depends_on = [ module.frontendsubnet, module.vnet ]
  name                 = var.frontendsubnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}

output "frsub_id" {
  value = data.azurerm_subnet.frsub.id
}

data "azurerm_subnet" "bksub" {
    depends_on = [ module.backendsubnet, module.vnet ]
  name                 = var.backendsubnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}

output "bksub_id" {
  value = data.azurerm_subnet.bksub.id
}

data "azurerm_network_interface" "frnic" {
    depends_on = [ module.frontendvm ]
  name                = var.frontendnic_name
  resource_group_name = var.rg_name
}

output "frnic_id" {
  value = data.azurerm_network_interface.frnic.id
}

data "azurerm_network_interface" "bknic" {
    depends_on = [ module.backendvm ]
  name                = var.backendnic_name
  resource_group_name = var.rg_name
}

output "bknic_id" {
  value = data.azurerm_network_interface.bknic.id
}



