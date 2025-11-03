output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = azurerm_public_ip.vm_ip.ip_address
}

output "vm_id" {
  description = "ID of the created VM"
  value       = azurerm_windows_virtual_machine.vm.id
}
