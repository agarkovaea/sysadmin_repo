output "vm_public_ips" {
  description = "Public IP addresses of VMs"
  value       = yandex_compute_instance.devops_vm[*].network_interface[0].nat_ip_address
}

output "vm_names" {
  description = "VM names"
  value       = yandex_compute_instance.devops_vm[*].name
}

output "proxy_ip" {
  value = yandex_compute_instance.devops_vm[0].network_interface[0].nat_ip_address
}

output "backend_ips" {
  value = [
    for vm in yandex_compute_instance.devops_vm :
    vm.network_interface[0].nat_ip_address
    if vm.name != "devops-vm-1"
  ]
}
