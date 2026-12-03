variable "location" {
  type    = string
  default = "East US"
}

variable "rg_name" {
  type    = string
  default = "tf-vm-lab-rg"
}

variable "vm_size" {
  type    = string
  default = "Standard_D2s_v4"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}
