module "rg" {
  source              = "../../module/01_azurerm_rg"
  resource_group_name = var.rg_name
  location_name       = var.location
}

module "vnet" {
  depends_on = [ module.rg ]
  source              = "../../module/02_azurerm_vnet"
  vnet_name           = var.vnet_name
  location_name       = var.location
  resource_group_name = var.rg_name
  address_space       = var.address_space
}

module "frontendsubnet" {
  depends_on = [ module.vnet ]
  source               = "../../module/03_azurerm_subnet"
  subnet_name          = var.frontendsubnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes     = var.address_prefixes

}

module "backendsubnet" {
  depends_on = [ module.vnet ]
  source               = "../../module/03_azurerm_subnet"
  subnet_name          = var.backendsubnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes     = var.address_prefixes

}

module "pip" {
  depends_on = [ module.rg ]
  source              = "../../module/04_azurerm_pip"
  pip_name            = var.pip_name
  location            = var.location
  resource_group_name = var.rg_name

}

module "bastion_subnet" {
  depends_on = [ module.vnet ]
  source               = "../../module/03_azurerm_subnet"
  subnet_name          = var.bastionsubnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes     = var.address_prefixes

}

module "bastion" {
  depends_on = [ module.bastion_subnet, module.rg, module.pip ]
  source                = "../../module/05_azurerm_bastion"
  bastion_name          = var.bastion_name
  location              = var.location
  resource_group_name   = var.rg_name
  ip_configuration_name = var.ip_config_name
  subnet_id             = data.azurerm_subnet.bsub.id
  public_ip_address_id  = data.azurerm_public_ip.pipdata.id

}

module "frontendvm" {
  depends_on = [ module.rg, module.frontendsubnet ]
source = "../../module/06_azurerm_vm"
vm_name = var.frontendvm_name
resource_group_name = var.rg_name
location = var.location
admin_username = data.azurerm_key_vault_secret.username.value
admin_password = data.azurerm_key_vault_secret.password.value
nic_name = var.frontendnic_name
ip_configuration_name = var.frontend_ipconfig
subnet_id = data.azurerm_subnet.frsub.id

}

module "backendvm" {
  depends_on = [ module.rg, module.backendsubnet ]
source = "../../module/06_azurerm_vm"
vm_name = var.backendvm_name
resource_group_name = var.rg_name
location = var.location
admin_username = data.azurerm_key_vault_secret.username.value
admin_password = data.azurerm_key_vault_secret.password.value
nic_name = var.backendnic_name
ip_configuration_name = var.backend_ipconfig
subnet_id = data.azurerm_subnet.bksub.id

}

module "frontnsg" {
  depends_on = [ module.rg ]
  source = "../../module/07_azurerm_nsg"
  nsg_name = var.frontnsg_name
  location = var.location
  resource_group_name = var.rg_name
  
}

module "frontnsga" {
  depends_on = [ module.frontnsg ]
  source = "../../module/08_azurerm_nsg_association"
 network_interface_id = data.azurerm_network_interface.frnic.id
 network_security_group_id = module.frontnsg.nsg_id
}

module "backnsg" {
  depends_on = [ module.rg ]
  source = "../../module/07_azurerm_nsg"
  nsg_name = var.backnsg_name
  location = var.location
  resource_group_name = var.rg_name
  
}

module "backnsga" {
  depends_on = [ module.backnsg ]
  source = "../../module/08_azurerm_nsg_association"
 network_interface_id = data.azurerm_network_interface.bknic.id
 network_security_group_id = module.backnsg.nsg_id
}

module "sql" {
  depends_on = [ module.rg ]
  source = "../../module/09_azurerm_sql"
  server_name = var.sqlserver_name
  resource_group_name = var.rg_name
  location = var.location
  administrator_login = data.azurerm_key_vault_secret.username.value
  administrator_login_password = data.azurerm_key_vault_secret.password.value
  database_name = var.database_name  
}