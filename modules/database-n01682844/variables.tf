variable "prefix" {}
variable "location" {}
variable "resource_group_name" {}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}
variable "tags" {}
variable "database_location" {}
