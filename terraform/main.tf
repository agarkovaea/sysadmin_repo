data "yandex_vpc_subnet" "devops_subnet" {
  subnet_id = "fl84qnonrrjbuim52sfc"
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

resource "yandex_compute_instance" "devops_vm" {
  count = var.vm_count

  name = "devops-vm-${count.index + 1}"

  zone        = var.zone
  platform_id = "standard-v3"

  resources {
    cores  = var.vm_cores
    memory = var.vm_memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id = data.yandex_vpc_subnet.devops_subnet.id
    nat       = true
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file("/home/agarkovaea/.ssh/id_ed25519_devops.pub")}"
  }
}
