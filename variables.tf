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

variable "admin_ssh_public_key" {
  description = "SSH public key for the VM admin user"
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAmAfXm1okDqUPRC4/Qnv2D65GKkF49iUCR1gZF6I081 azureuser@chay"
}
