variable "rg_name" {
    type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "frontendsubnet_name" {
  type = string
  
}

variable "backendsubnet_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
  
}

variable "pip_name" {
  type = string
}

variable "bastion_name" {
  type = string  
}

variable "ip_config_name" {
  type = string
}

variable "bastionsubnet_name" {
  type = string
}

variable "frontendvm_name" {
  type = string
}

variable "frontendnic_name" {
  type = string
}

variable "frontend_ipconfig" {
  type = string
}

variable "backendvm_name" {
  type = string
}

variable "backendnic_name" {
  type = string
}

variable "backend_ipconfig" {
  type = string
}


variable "frontnsg_name" {
 type = string 
}

variable "backnsg_name" {
 type = string 
}


variable "sqlserver_name" {
  type = string
}

variable "database_name" {
  type = string
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type = string
  sensitive   = true
}