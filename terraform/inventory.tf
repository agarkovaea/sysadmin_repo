resource "local_file" "ansible_inventory" {
  content = templatefile(
    "${path.module}/inventory.ini.tpl",
    {
      proxy_ip   = yandex_compute_instance.devops_vm[0].network_interface[0].nat_ip_address
      backend_ips = slice(
  yandex_compute_instance.devops_vm[*].network_interface[0].nat_ip_address,
  1,
  length(yandex_compute_instance.devops_vm)
)
    }
  )

  filename = "../ansible/inventory.ini"
}
