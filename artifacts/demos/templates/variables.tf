variable "resource_group_name" {
  default = "demo-rg-1"
}

variable "location" {
  default = "Denmark East"
}

variable "vm_name" {
  default = "demo-vm"
}

variable "admin_username" {
  default = "azureuser"
}

variable "name" {
  description = "Name to use in the template"
  default     = "world"
}
