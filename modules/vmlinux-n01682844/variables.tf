variable "prefix" {}
variable "location" {}
variable "resource_group_name" {}
variable "subnet_id" {}
variable "storage_account_uri" {}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}
variable "tags" {}
