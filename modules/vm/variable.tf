variable "public_ip_name" {
  type = string
}
variable "location" {
    type = string
}
variable "resource_group_name" {
  type = string
}
variable "public_ip_allocation" {
  type = string
}
variable "nic_name" {
  type = string
}
variable "subnet_id" {
  type = string
}
variable "vm_name" {
  type = string
}
variable "vm_size" {
  type = string
}
variable "admin_username" {
  type = string
}
variable "ssh_public_key" {
  type = string
}
variable "os_disk_size_gb" {
  type = number
}

variable "nsg_id" {
  type = string
}

variable "source_image_id" {
  type = string
}