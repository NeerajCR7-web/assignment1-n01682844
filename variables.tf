variable "location" {
  default = "Canada Central"
}

variable "prefix" {
  default = "n01682844"
}

variable "admin_username" {
  default = "azureuser"
}

variable "admin_password" {
  default   = "Password1234!"
  sensitive = true
}

variable "database_location" {
  default = "Canada Central"
}
