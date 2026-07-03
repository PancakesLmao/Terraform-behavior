variable "subscription_id" {}
variable "resource_group_name" {}
variable "vnet_name" {}
variable "subnet_name" {}
variable "subnet_cidr" {}
variable "vm_name" {}
variable "vm_size" {}
variable "boot_disk_size" {}
variable "boot_disk_type" {}
variable "data_disk_name" {}
variable "data_disk_size" {}
variable "data_disk_type" {}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}

