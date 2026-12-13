###vm web vars

variable "vm_web_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Семейство образа для ВМ web"
}

variable "vm_web_name" {
  type        = string
  default     = "netology"
  description = "Имя ВМ web"
}

#variable "vm_web_platform_id" {
#  type        = string
#  default     = "standard-v3"
#  description = "Платформа ВМ web"
#}
#
#variable "vm_web_cores" {
#  type        = number
#  default     = 2
#  description = "Число vCPU ВМ web"
#}
#
#variable "vm_web_memory" {
#  type        = number
#  default     = 2
#  description = "Объём RAM в ГБ ВМ web"
#}
#
#variable "vm_web_core_fraction" {
#  type        = number
#  default     = 20
#  description = "Гарантированная доля vCPU, % ВМ web"
#}
#
#variable "vm_web_preemptible" {
#  type        = bool
#  default     = true
#  description = "Прерываемая ли ВМ web"
#}
#
###vm db vars

variable "vm_db_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Семейство образа для ВМ db"
}

variable "vm_db_name" {
  type        = string
  default     = "netology"
  description = "Имя ВМ db"
}

#variable "vm_db_platform_id" {
#  type        = string
#  default     = "standard-v3"
#  description = "Платформа ВМ db"
#}
#
#variable "vm_db_cores" {
#  type        = number
#  default     = 2
#  description = "Число vCPU ВМ db"
#}
#
#variable "vm_db_memory" {
#  type        = number
#  default     = 2
#  description = "Объём RAM в ГБ ВМ db"
#}
#
#variable "vm_db_core_fraction" {
#  type        = number
#  default     = 20
#  description = "Гарантированная доля vCPU, % ВМ db"
#}
#
#variable "vm_db_preemptible" {
#  type        = bool
#  default     = true
#  description = "Прерываемая ли ВМ db"
#}
#
#variable "vm_db_zone" {
#  type        = string
#  default     = "ru-central1-d"
#  description = "Зона размещения ВМ db"
#}
###vms resources

variable "vms_resources" {
  type = map(object({
    platform_id   = string
    zone          = string
    cores         = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    hdd_type      = string
    preemptible   = bool
  }))
  description = "Ресурсы и параметры ВМ (веб и бд)"
  default = {
    web = {
      platform_id   = "standard-v3"
      zone          = "ru-central1-a"
      cores         = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 10
      hdd_type      = "network-hdd"
      preemptible   = true
    }
    db = {
      platform_id   = "standard-v3"
      zone          = "ru-central1-d"
      cores         = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 10
      hdd_type      = "network-ssd"
      preemptible   = true
    }
  }
}
###vms metadata

variable "vms_metadata" {
  type        = map(string)
  description = "Общая metadata для всех ВМ"
  default = {
    serial-port-enable = "1"
  }
}
