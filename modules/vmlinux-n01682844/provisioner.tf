resource "null_resource" "linux_hostname_check" {
  depends_on = [
    azurerm_linux_virtual_machine.linux_vm
  ]

  triggers = {
    hostnames = join(",", [for vm in azurerm_linux_virtual_machine.linux_vm : vm.computer_name])
  }

  connection {
    type     = "ssh"
    host     = azurerm_public_ip.linux_pip["linux1"].ip_address
    user     = var.admin_username
    password = var.admin_password
    timeout  = "5m"
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Connected Linux VM hostname:'",
      "hostname",
      "echo 'All Linux VM hostnames:'",
      "echo '${azurerm_linux_virtual_machine.linux_vm["linux1"].computer_name}'",
      "echo '${azurerm_linux_virtual_machine.linux_vm["linux2"].computer_name}'",
      "echo '${azurerm_linux_virtual_machine.linux_vm["linux3"].computer_name}'"
    ]
  }
}
