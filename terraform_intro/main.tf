provider "yandex" {}

provider "docker" {
  host = "ssh://ubuntu@51.250.68.175:22"   # IP из terraform output external_ip
  ssh_opts = ["-i", "/home/user/Downloads/main-key/main-key"]
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_vpc_network" "main" {
  name = "net-terraform"
}

resource "yandex_vpc_subnet" "main" {
  name           = "subnet-terraform"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}

resource "yandex_compute_instance" "vm-1" {
  name        = "terraform-vm"
  platform_id = "standard-v3"
  zone        = "ru-central1-a"

  resources {
    cores  = 2
    memory = 2
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = 10
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.main.id
    nat       = true          # внешний IP, чтобы ходить по SSH с хоста
  }

  metadata = {
    ssh-keys = "ubuntu:${file("main-key.pub")}"
  }
}

resource "random_password" "mysql_root_password" {
  length           = 16
  special          = true
  override_special = "_-"
}

resource "random_password" "mysql_user_password" {
  length           = 16
  special          = true
  override_special = "_-"
}

resource "docker_image" "mysql" {
  name         = "mysql:8"
  keep_locally = true
}

resource "docker_container" "mysql" {
  name  = "example_${random_password.mysql_root_password.result}"
  image = docker_image.mysql.image_id

  env = [
    "MYSQL_ROOT_PASSWORD=${random_password.mysql_root_password.result}",
    "MYSQL_DATABASE=wordpress",
    "MYSQL_USER=appuser",
    "MYSQL_PASSWORD=${random_password.mysql_user_password.result}",
  ]

  ports {
    internal = 3306
    ip       = "127.0.0.1"
  }
}

output "external_ip" {
  value = yandex_compute_instance.vm-1.network_interface.0.nat_ip_address
}

output "root_password" {
  value     = random_password.mysql_root_password.result
  sensitive = true
}

output "user_password" {
  value     = random_password.mysql_user_password.result
  sensitive = true
}
