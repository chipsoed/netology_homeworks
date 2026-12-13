###cloud vars


variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "subnet_d_zone" {
type = string
default = "ru-central1-d"
description = "Зона подсети develop-d"
}

variable "subnet_d_cidr" {
type = list(string)
default = ["10.0.2.0/24"]
description = "CIDR подсети develop-d"
}

###ssh vars

variable "vms_ssh_root_key" {
  type        = string
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDg3eD8A+e98DbF9QJXUu1mmqqUkXnzsRKIeNmNk5fFjRpBUyOnQApqjC53EpZJ2AumK59/bNVZheebVy+GTBadhhsO2UtSYCaouPdnb0hWry+I2hv2LWkT/tYBlnJJxhfCoWD0VHWO62IgDJ8dU2mIivvaGH9B2MK4/fRk+hD5jgBfiFYMQ6VCMMdN4puYluybRQ+NAibrnE4xVgAtzDlcmWETBPRj1b2yL6gjOOfsXm2dzwC9dWs5rB9rYQuO7bL9GPHzDxWnWnawlLMkX/fagWv5GBjtWONRWrv4gf+YX9ilcQYDiYRA49pCgp8mZH70NLdArc4wSA/Izdi0os4f"
  description = "Public key for VMs"
}
