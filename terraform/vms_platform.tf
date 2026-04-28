###cloud vars
variable "vm_db_default_zone" {
  type        = string
  default     = "ru-central1-b"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "vm_db_default_cidr" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vm_db_OSName" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Distr OS"
}

variable "vm_db_name" {
  type        = string
  default     = "netology-develop-platform-db"
  description = "VM Name"
}

variable "vm_db_platform_id" {
  type        = string
  default     = "standard-v2"
  description = "Platform ID"
}

variable "vm_db_user" {
  type        = string
  default     = "ubuntu"
  description = "User OS"
}


variable "vm_db_preemptible" {
  type        = bool
  default     = true
  description = "Preemptible"
}

variable "vm_db_nat" {
  type        = bool
  default     = false
  description = "NAT"
}

# variable "vm_db_serial-port-enable" {
#   type        = number
#   default     = 1
#   description = "Serial port"
# }

# variable "vm_db_instance_resources" {
#     type = object({
#       cores = number
#       memory = number
#       core_fraction = number
#     })

#     default = {
#       cores = 2
#       memory = 2
#       core_fraction = 20
#     }
# }