resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}
resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc_name
  zone           = var.default_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr
}

resource "yandex_vpc_subnet" "develop_d" {
  name           = "${var.vpc_name}-d"
  zone           = var.subnet_d_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.subnet_d_cidr
}

data "yandex_compute_image" "ubuntu" {
  family = var.vm_web_image_family
}

#resource "yandex_compute_instance" "platform" {
#  name        = local.web_instance_name
#  platform_id = var.vm_web_platform_id
#  zone        = var.vm_web_zone
#  resources {
#    cores         = var.vm_web_cores
#    memory        = var.vm_web_memory
#    core_fraction = var.vm_web_core_fraction
#  }
#  boot_disk {
#    initialize_params {
#      image_id = data.yandex_compute_image.ubuntu.image_id
#    }
#  }
#  scheduling_policy {
#    preemptible = var.vm_web_preemptible
#  }
#  network_interface {
#    subnet_id = yandex_vpc_subnet.develop.id
#    nat       = true
#  }
#
#  metadata = {
#    serial-port-enable = 1
#    ssh-keys           = "ubuntu:${var.vms_ssh_root_key}"
#  }
#}
#
#resource "yandex_compute_instance" "platform_db" {
#  name        = local.db_instance_name
#  platform_id = var.vm_db_platform_id
#  zone        = var.vm_db_zone
#  resources {
#    cores         = var.vm_db_cores
#    memory        = var.vm_db_memory
#    core_fraction = var.vm_db_core_fraction
#  }
#  boot_disk {
#    initialize_params {
#      image_id = data.yandex_compute_image.ubuntu.image_id
#    }
#  }
#  scheduling_policy {
#    preemptible = var.vm_db_preemptible
#  }
#  network_interface {
#    subnet_id = yandex_vpc_subnet.develop_d.id
#    nat       = true
#  }
#  metadata = {
#    serial-port-enable = 1
#    ssh-keys           = "ubuntu:${var.vms_ssh_root_key}"
#  }
#}

resource "yandex_compute_instance" "platform" {
  name        = local.web_instance_name
  platform_id = var.vms_resources.web.platform_id
  zone        = var.vms_resources.web.zone

  resources {
    cores         = var.vms_resources.web.cores
    memory        = var.vms_resources.web.memory
    core_fraction = var.vms_resources.web.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vms_resources.web.hdd_size
      type     = var.vms_resources.web.hdd_type
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources.web.preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  metadata = merge(var.vms_metadata, {
    ssh-keys = "ubuntu:${var.vms_ssh_root_key}"
  })
}


resource "yandex_compute_instance" "platform_db" {
  name        = local.db_instance_name
  platform_id = var.vms_resources.db.platform_id
  zone        = var.vms_resources.db.zone

  resources {
    cores         = var.vms_resources.db.cores
    memory        = var.vms_resources.db.memory
    core_fraction = var.vms_resources.db.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vms_resources.db.hdd_size
      type     = var.vms_resources.db.hdd_type
    }
  }

  scheduling_policy {
    preemptible = var.vms_resources.db.preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop_d.id
    nat       = true
  }

  metadata = merge(var.vms_metadata, {
    ssh-keys = "ubuntu:${var.vms_ssh_root_key}"
  })
}
