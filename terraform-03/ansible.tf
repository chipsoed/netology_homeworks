# Переменная-переключатель запуска Ansible
variable "web_provision" {
  type        = bool
  default     = true
  description = "ansible provision switch variable"
}

# Генерация inventory-файла из шаблона
resource "local_file" "hosts_templatefile" {
  content = templatefile("${path.module}/hosts.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = yandex_compute_instance.db
    storage    = [yandex_compute_instance.storage]
  })
  filename = "${abspath(path.module)}/hosts.ini"
}

# Автоматический запуск Ansible после создания всех ВМ
resource "terraform_data" "web_hosts_provision" {
  count = var.web_provision == true ? 1 : 0

  depends_on = [
    yandex_compute_instance.web,
    yandex_compute_instance.db,
    yandex_compute_instance.storage,
    local_file.hosts_templatefile,
  ]

  # Добавление приватного SSH-ключа в ssh-agent
  provisioner "local-exec" {
    command    = "eval $(ssh-agent) && cat ~/.ssh/main-key | ssh-add -"
    on_failure = continue
  }

  # Запуск ansible-playbook
  provisioner "local-exec" {
    command    = "ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i ${abspath(path.module)}/hosts.ini ${abspath(path.module)}/test.yml"
    on_failure = continue
    environment = {
      ANSIBLE_HOST_KEY_CHECKING = "False"
    }
  }

  # Пересоздание ресурса при изменении inventory-файла
  triggers_replace = {
    template_rendered = local_file.hosts_templatefile.content
  }
}
